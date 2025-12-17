function plot_filter(a, b, dec, name, fs)
    freqz(b, a, 1024, fs);
    ax = findobj(gcf, 'Type', 'axes');
    title_ = 'АЧХ ' + name + ' 9-го порядка, знаков после запятой: ' + dec;
    title(ax(1), title_);
    xlabel(ax(1), "Частота");
    ylabel(ax(1), "Амплитуда");
    axis([0 8000 -300 10]);
    title_ = 'ФЧХ ' + name + ' 9-го порядка, знаков после запятой: ' + dec;

    title(ax(2), title_);
    xlabel(ax(2), "Частота");
    ylabel(ax(2), "Фаза");
end