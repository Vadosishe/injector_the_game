class_name Balance
extends RefCounted

## Настройки баланса и константы игры «Инжектор»

# --- Виртуальная память ---
const MEMORY_SIZE: int = 4096
const NOISE_CELLS_MUTATION_RATE: float = 0.05 # Частота изменения шума

# --- Сканер ---
const SCAN_MAX_RESULTS: int = 500

# --- Интерпретатор мини-Python ---
const DEFAULT_OP_BUDGET: int = 300 # Бюджет операций на один вызов on_tick()

# --- Античит ---
const MAX_HEAT: float = 100.0
const HEAT_DECAY_PER_SECOND: float = 5.0

# Шкала памяти
const MEMORY_DESYNC_HEAT_PER_SEC: float = 8.0 # Постоянный нагрев при рассинхроне с тенью
const MEMORY_JUMP_HEAT_MULTIPLIER: float = 15.0 # Множитель скачка значений

# Шкала поведения
const MIN_HUMAN_REACTION_MS: int = 120 # Реакция быстрее 120 мс считается подозрительной
const MAX_HUMAN_AIM_SPEED_DEG_PER_SEC: float = 720.0 # Макс. скорость поворота мыши
