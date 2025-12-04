%% Осциллятор ван дер Поля
mu = 1; % Коэффициент затухания

function dxdt = van_der_Pol(t, x)
    dxdt = zeros(2,1);
    dxdt(1) = x(2);
    dxdt(2) = mu * (1 - x(1)^2) * x(2) - x(1);
end

tspan = [0 20];
x0 = [2; 0];
[t, x] = ode45(@van_der_Pol, tspan, x0);

figure;
subplot(2,1,1);
plot(t, x(:,1), 'DisplayName', 'Положение x(t)');
title('Осциллятор ван дер Поля: Положение');
xlabel('Время (с)');
ylabel('x(t)');
legend;

subplot(2,1,2);
plot(x(:,1), x(:,2), 'DisplayName', 'Фазовая траектория');
title('Осциллятор ван дер Поля: Фазовая траектория');
xlabel('x(t)');
ylabel('dx/dt');
legend;
grid on;

%% Математический маятник
g = 9.81;
l = 1;

function dxdt = pendulum(t, x)
    dxdt = zeros(2,1);
    dxdt(1) = x(2);
    dxdt(2) = -(g/l) * sin(x(1));
end

tspan = [0 10];
x0 = [pi/4; 0];
[t, x] = ode45(@pendulum, tspan, x0);

figure;
subplot(2,1,1);
plot(t, x(:,1), 'DisplayName', 'Угол \theta(t)');
title('Математический маятник: Угол отклонения');
xlabel('Время (с)');
ylabel('\theta(t)');
legend;

subplot(2,1,2);
plot(x(:,1), x(:,2), 'DisplayName', 'Фазовая траектория');
title('Математический маятник: Фазовая траектория');
xlabel('\theta(t)');
ylabel('d\theta/dt');
legend;
grid on;
