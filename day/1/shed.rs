use anyhow::Result;
use itertools::Itertools;
use std::collections::BTreeMap;

fn main() -> Result<()> {
    let text = std::fs::read_to_string("input")?;

    let sled_ids: Vec<i32> = text.lines().map(|line| line.parse()).try_collect()?;

    let ids_by_count: BTreeMap<i32, i32> =
        sled_ids.into_iter().fold(BTreeMap::new(), |mut map, id| {
            *map.entry(id).or_insert(0) += 1;
            map
        });

    let top3 = ids_by_count
        .into_iter()
        .sorted_by_key(|(_, v)| 0 - v) // part 2: *v
        .map(|(k, _)| k)
        .take(3)
        .collect_vec();

    let product = top3.iter().fold(1, |x, y| x * y);

    println!("{}", product);

    Ok(())
}
