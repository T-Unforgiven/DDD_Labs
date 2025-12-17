function my_round(a, b, dec, name, fs)
    b_r = round(b, dec);
    a_r = round(a, dec);
    figure
    plot_filter(a_r, b_r, dec, name, fs)
end