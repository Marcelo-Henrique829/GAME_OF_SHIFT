
global.memory_fragment = {
    total: 0,
    coletados_por_sala: {},
    proxima_fase: noone
};

global.max_memories = 3

enum MEMORY_ID
{
    memory_1,
    memory_2,
    memory_3,
    memory_4
}

global.memories = [];

global.memories[MEMORY_ID.memory_1] = {
    sprite: spr_memory_1,
    texto: "I don't remember much, but I definitely don't remember being this ugly."
};

global.memories[MEMORY_ID.memory_2] = {
    sprite: spr_memory_2,
    texto: "I remember being the group's artist and working myself to the bone. I still don't understand why I can't remember everything."
};

global.memories[MEMORY_ID.memory_3] = {
    sprite: spr_memory_3,
    texto: "Wow, I drank a lot that day. There was this weird guy staring at me, though."
};

global.memories[MEMORY_ID.memory_4] = {
    sprite: spr_memory_4,
    texto: "Oh, that was a fun day. It was the last day of school that year, but about four guys were following me on my way home. That was weird."
};
