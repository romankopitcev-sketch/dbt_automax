{{
    config(
        materialized='view',
        tags=['default', 'etl_11_partner']
    )
}}

select
  partner_key,
  partner_first_name,
  partner_phone,
  partner_name,
  name_for_check,
  partner_first_name_old,
  gender,
  birth_date,
  email,
  date_of_registration,
  period_registration,
  manager_of_partner,
  divizion_registration,
  type_base,
  type_of_partner,
  is_natural_person,
  is_correct_name,
  is_correct_phone,
  dupl_phone,
  no_call,
  is_email,
  is_buyer,
  is_supplier,
  is_worker,
  is_card_worker,
  is_card_bonus_point,
  is_card_profi,
  count_active_cards,
  count_autos,
  count_bonus_points

from {{ source('default', 'etl_11_partner') }}
