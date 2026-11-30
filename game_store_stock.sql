begin;

do $$
declare
  updated_count integer;
begin
  with stock(id, price) as (
    values
      ('739df098-3177-41ae-a755-892c48e61982'::uuid, 120), -- Pluma de gaviota
      ('f7f6a6c4-d694-4353-a479-a4288e9b590e'::uuid, 120), -- Amuleto de hueso
      ('f9b2428b-68bf-46ee-96cd-54309c63c189'::uuid, 120), -- Capa de viaje
      ('6bb9da47-138b-4983-a11c-755be84cbf4a'::uuid, 320), -- Pluma de búho real
      ('ffe95d0f-b7f9-48bc-9768-208b35473252'::uuid, 320), -- Ojo de cristal
      ('fdad6167-004f-45dd-9c2f-9a4c98c8d15e'::uuid, 320), -- Tintero de sepia
      ('a825d55a-467f-4eac-b3bd-d3cc99128862'::uuid, 800), -- Pluma de cisne negro
      ('f37d3ffd-e011-4820-94ba-6a0d2ae09257'::uuid, 800), -- Escarabajo de jade
      ('8f776d31-721b-494f-97f4-42154848c6d1'::uuid, 800)  -- Manto del crepúsculo
  )
  update public.game_items item
  set price = stock.price,
      for_sale = true
  from stock
  where item.id = stock.id
    and item.kind = 'gear'
    and item.chest_origin = 'any';

  get diagnostics updated_count = row_count;
  if updated_count <> 9 then
    raise exception 'Expected to stock 9 existing gear items, updated %', updated_count;
  end if;
end;
$$;

commit;
