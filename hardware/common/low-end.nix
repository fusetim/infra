{
    nix.settings = {
        max-jobs = 2;
        max-substitution-jobs = 4;
    };

    # Cheaper on the CPU than zstd.
    boot.zswap.compressor = "lz4";
}