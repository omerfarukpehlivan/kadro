# -*- coding: utf-8 -*-
"""
TASK-199: Güncel Bilgiler şık sırasını canlıda dengeleyen migration'ı üretir.

Eski sıra konu kaynaklarından, yeni sıra `balance_correct_positions` çıktısından
alınır. Çalıştırma: python3 scripts/guncel_generator/build_option_order_migration.py
"""

import json
from pathlib import Path

import build_all_guncel as builder
import sql_helper as sh

REPO_ROOT = Path(__file__).resolve().parents[2]
TARGET = REPO_ROOT / "docs" / "supabase_migrations" / "28_task199_guncel_option_order.sql"


def changed_rows() -> list:
    rows = []
    for old_topic, new_topic in zip(builder.TOPICS, builder.balanced_topics()):
        for old, new in zip(old_topic["questions"], new_topic["questions"]):
            if old["options"] == new["options"]:
                continue
            old_data = {"options": old["options"], "correctIndex": old["correctIndex"]}
            new_data = {"options": new["options"], "correctIndex": new["correctIndex"]}
            # perm[eski indeks] = yeni indeks
            perm = [new["options"].index(option) for option in old["options"]]
            rows.append((old["prompt_text"].strip(), old_data, new_data, perm))
    return rows


def sql_text(value: str) -> str:
    return "'" + sh.escape_sql_str(value) + "'"


def sql_json(value: dict) -> str:
    return sql_text(json.dumps(value, ensure_ascii=False)) + "::jsonb"


def build_sql() -> str:
    rows = changed_rows()
    values = ",\n".join(
        f"  ({sql_text(prompt)},\n   {sql_json(old)},\n   {sql_json(new)},\n"
        f"   array[{','.join(map(str, perm))}])"
        for prompt, old, new, perm in rows
    )
    return f"""-- =============================================================================
-- 28_task199_guncel_option_order.sql — TASK-199: Güncel Bilgiler şık sırası
-- =============================================================================
-- Güncel sorularında doğru şık neredeyse hep A idi. {len(rows)} sorunun şık sırası ve
-- correctIndex değeri birlikte değişir; soru metni ve şık metinleri değişmez.
-- Küçükten büyüğe sayı dizisi olan şıklar yerinde kalır.
-- Yarım kalan testlerdeki (user_active_attempts) işaretli şıklar yeni sıraya taşınır.
-- Yanlış defteri ve çözüm kayıtları şık metni tuttuğu için etkilenmez.
--
-- Üretici: scripts/guncel_generator/build_option_order_migration.py (elle düzenlemeyin).
-- Bir soru ne eski ne yeni haliyle bulunamazsa hiçbir satır değişmez. Idempotenttir.
-- Ardından 26_task141_ekpss_sharing_rules.sql yeniden çalıştırılır.
-- Editör "RLS" uyarısı gösterirse "Run without RLS" seçin.
-- =============================================================================

begin;

drop table if exists pg_temp.task199_order;
create temp table task199_order (
  prompt text primary key, eski jsonb not null, yeni jsonb not null, perm int[] not null
) on commit preserve rows;

insert into task199_order (prompt, eski, yeni, perm) values
{values};

do $$
declare
  eksik int;
begin
  select count(*) into eksik
    from task199_order t
   where not exists (
     select 1 from public.questions q
      where q.lesson = 'Güncel Bilgiler'
        and q.question_type = 'multiple_choice'
        and q.prompt_text = t.prompt
        and (q.interaction_data @> t.eski or q.interaction_data @> t.yeni));
  if eksik > 0 then
    raise exception 'TASK-199: % soru beklenen haliyle bulunamadı; değişiklik yapılmadı.', eksik;
  end if;
end $$;

drop table if exists pg_temp.task199_hedef;
create temp table task199_hedef on commit preserve rows as
  select q.id, t.yeni, t.perm
    from task199_order t
    join public.questions q
      on q.lesson = 'Güncel Bilgiler'
     and q.question_type = 'multiple_choice'
     and q.prompt_text = t.prompt
     and q.interaction_data -> 'options' = t.eski -> 'options';

-- Yarım kalan testler: işaretli şık indeksleri yeni sıraya taşınır.
update public.user_active_attempts a
   set answers = (
         select coalesce(jsonb_object_agg(
                  c.key,
                  case
                    when h.id is not null and c.value::text ~ '^[0-4]$'
                      then to_jsonb(h.perm[(c.value::text)::int + 1])
                    else c.value
                  end), '{{}}'::jsonb)
           from jsonb_each(a.answers) c
           left join task199_hedef h
             on c.key ~ '^[0-9]{{1,3}}$'
            and h.id::text = a.question_ids[(c.key)::int + 1]),
       updated_at = now()
 where a.answers <> '{{}}'::jsonb
   and exists (select 1 from task199_hedef h where h.id::text = any (a.question_ids));

update public.questions q
   set interaction_data = q.interaction_data || h.yeni
  from task199_hedef h
 where q.id = h.id;

commit;

-- Beklenen sonuç: her harf 240 sorunun %15–25'i.
select chr(65 + (interaction_data ->> 'correctIndex')::int) as dogru_sik,
       count(*) as soru,
       round(100.0 * count(*) / sum(count(*)) over (), 1) as yuzde
  from public.questions
 where lesson = 'Güncel Bilgiler' and question_type = 'multiple_choice' and is_active
 group by 1
 order by 1;
"""


if __name__ == "__main__":
    TARGET.write_text(build_sql(), encoding="utf-8")
    print(f"{TARGET.name}: {len(changed_rows())} soru")
