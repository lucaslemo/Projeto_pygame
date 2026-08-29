# Projeto_pygame
## Sobre o Projeto
Projeto proposto na disciplina de Laboratório de Programação no ano de 2021, para obtenção de pontuação na mesma.

## Sobre o Jogo
Invasores do Espaço, como o nome sugere, é uma reimplementação do clássico Space Invaders, usando a biblioteca de jogos PyGame. 

## Como rodar com Docker
Não é necessário instalar Python nem PyGame na máquina — só Docker.

```bash
docker compose up -d
```

A janela do jogo abre direto no desktop (no WSL2 isso usa o WSLg; em Linux nativo,
o X11 da sessão). Para acompanhar/encerrar:

```bash
docker compose logs -f jogo   # ver a saída do jogo
docker compose down           # fechar o jogo e remover o container
```

### Alternativa: jogar pelo navegador
Caso o desktop não tenha X11 disponível, existe um modo com display virtual + noVNC:

```bash
docker compose --profile navegador up -d
```

Depois acesse <http://localhost:8090/vnc.html> e clique em *Connect*.
Para usar outra porta: `PORTA_JOGO=9000 docker compose --profile navegador up -d`.

### Controles
- `W A S D` ou setas — mover a nave
- `Espaço` — atirar
- `Esc` — menu principal
- Clique do mouse — pausar

