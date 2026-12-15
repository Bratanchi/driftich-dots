precision highp float;

varying vec2 v_coords;
uniform sampler2D tex;
uniform vec2 u_camera;
uniform vec2 u_output_size;
uniform vec2 u_texture_size;

void main() {
    // Коэффициент параллакса: 0.05 = легкое движение (5% от скорости холста).
    // Поставь 0.1 или 0.15, если хочешь сдвиг побольше.
    float parallax = 0.05;

    // Подгоняем картинку под размер экрана с сохранением пропорций (cover)
    float screen_aspect = u_output_size.x / u_output_size.y;
    float tex_aspect = u_texture_size.x / u_texture_size.y;
    vec2 scale = vec2(1.0);
    if (screen_aspect > tex_aspect) {
        scale.y = tex_aspect / screen_aspect;
    } else {
        scale.x = screen_aspect / tex_aspect;
    }

    // Немного увеличиваем картинку (на 10%), чтобы при сдвиге реже доходить до краев
    vec2 uv = (v_coords - 0.5) * scale * 0.9 + 0.5;

    // Добавляем смещение от движения камеры
    uv += (u_camera * parallax) / u_output_size;

    // Зеркальное повторение на случай, если уехать далеко от центра
    vec2 m = mod(uv, 2.0);
    uv = mix(m, 2.0 - m, step(1.0, m));

    gl_FragColor = texture2D(tex, uv);
}

