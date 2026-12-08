# Template: TV T-bar (vídeo do cliente + produtos)

Vídeo 1920×1080, 16 s, para telas de TV. Começa e termina em tela cheia, então roda em loop sem corte.

1. **0–2,5 s:** o vídeo do cliente ocupa a tela inteira.
2. **2,5 s:** o vídeo encolhe para 1440×810 e abre a coluna de destaque à direita e a barra de produtos embaixo.
3. **3,3–13 s:** os 3 primeiros produtos se revezam no destaque. A troca é uma faixa colorida que varre a coluna, o produto entra girando e o preço conta a partir do zero. A barra de baixo acompanha e acende o mesmo produto.
4. **13–16 s:** as barras saem e o vídeo volta à tela cheia.

## Usar para um cliente novo

1. Copie esta pasta inteira, por exemplo para `clientes\<cliente>`.
2. **Vídeo:** substitua `assets/client-video.mp4` pelo vídeo do cliente, de preferência horizontal 16:9.
   - Se ele tiver menos de 16 s, repita com: `ffmpeg -stream_loop 3 -i video.mp4 -t 16 -an assets/client-video.mp4`
3. **Produtos:** coloque as fotos em PNG com fundo transparente em `assets/`.
4. **Dados:** edite `regions.json`, com uma linha por região ou versão:
   - `name`: nome do arquivo de saída (`renders/tv-<name>.mp4`)
   - `brand`, `barTitle`, `featuredLabel`: textos
   - `accent`: cor da região
   - `products`: lista em texto JSON com `name`, `price`, `old` (preço antigo, pode ficar vazio) e `img`. Os 3 primeiros viram destaque.
5. **Conferir:** rode `npx hyperframes check` e, para ver ao vivo, `npm run dev`.
6. **Renderizar todas as versões:**
   ```
   npx hyperframes render --batch regions.json --output "renders/tv-{name}.mp4" --strict-variables
   ```

Precisa de Node 22+ e FFmpeg. O CLI usado foi o `hyperframes@0.10.21`.

## Ajustes comuns

Todos ficam em `index.html`:

- **Tamanho do vídeo encolhido:** `const S = 1440 / 1920`. Se mudar, ajuste também `#side` e `#bar` no CSS.
- **Tempo de cada destaque:** `const slots = [3.35, 6.6, 9.85]`.
- **Duração total:** `data-duration="16"` no `#root` e nos clips.
