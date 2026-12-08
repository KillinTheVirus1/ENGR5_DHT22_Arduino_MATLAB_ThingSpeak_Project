% Simulated Live Plot
figure('Name', 'Live DHT22 Sensor Data', 'NumberTitle', 'off');
hTemp = animatedline('Color', 'r', 'LineWidth', 1.5);
hHum = animatedline('Color', 'b', 'LineWidth', 1.5);
title('Live Temperature & Humidity Readings');
xlabel('Sample #');
ylabel('Reading (°C / %');
legend('Temperature (°C)', 'Humidity (%)', 'Location', 'northwest');

for k = 1:25
    temperature = 23.5 + (rand - 0.5) * 3;
    humidity    = 52.0 + (rand - 0.5) * 8;
    addpoints(hTemp, k, temperature);
    addpoints(hHum, k, humidity);
drawnow;

fprintf('Sample %2d -> Temperature: %.2f °C, Humidity: %.2f %%\n', ...
    k, temperature, humidity);
pause(0.2);
end

