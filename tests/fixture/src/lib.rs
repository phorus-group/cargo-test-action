pub fn add(a: u32, b: u32) -> u32 {
    a + b
}

#[cfg(test)]
mod tests {
    #[test]
    fn adds() {
        assert_eq!(super::add(1, 2), 3);
    }

    #[test]
    fn adds_zero() {
        assert_eq!(super::add(0, 2), 2);
    }

    #[test]
    #[ignore]
    fn ignored() {}

    #[test]
    fn fails_when_asked() {
        assert!(std::env::var("FIXTURE_FAIL").is_err());
    }
}
