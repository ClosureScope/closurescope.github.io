import assert from 'node:assert/strict';
import { mkdtemp, readFile, writeFile, rm } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { test } from 'node:test';
import { typst } from '../scripts/build-posts.mjs';

test('SVG math exports constructs unsupported by native MathML without emitting MathML', async () => {
  const directory = await mkdtemp(join(tmpdir(), 'math-export-'));
  const webMath = resolve('typst/web-math.typ');
  try {
    const input = join(directory, 'constructs.typ');
    const output = join(directory, 'out.html');
    for (const expression of ['overline(x)', 'underline(x)', 'cancel(x)']) {
      await writeFile(input, `#import "${webMath}": web-equation\n#show math.equation: web-equation\n$ ${expression} $`);
      typst(['compile', '--root', '/', '--features', 'html', input, output]);
      const html = await readFile(output, 'utf8');
      assert(html.includes('<svg'), `${expression}: exports SVG`);
      assert(!html.includes('<math'), `${expression}: omits MathML`);
    }
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});
