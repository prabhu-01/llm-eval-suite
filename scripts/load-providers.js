// scripts/load-providers.js
// Run: node scripts/load-providers.js
// Shows which providers are currently active based on your .env

require('dotenv').config();

const providers = {
  'Groq':        process.env.GROQ_API_KEY,
  'Mistral':     process.env.MISTRAL_API_KEY,
  'Gemini':      process.env.GEMINI_API_KEY,
  'OpenRouter':  process.env.OPENROUTER_API_KEY,
  'Together AI': process.env.TOGETHER_API_KEY,
  'Cohere':      process.env.COHERE_API_KEY,
  'OpenAI':      process.env.OPENAI_API_KEY,
  'Anthropic':   process.env.ANTHROPIC_API_KEY,
};

console.log('\n=== Active Providers ===');
Object.entries(providers).forEach(([name, key]) => {
  const status = key ? '✅ ACTIVE' : '⬜ not set';
  console.log(`  ${name.padEnd(12)} ${status}`);
});
console.log(`\n  Judge Model: ${process.env.JUDGE_PROVIDER || 'not set'}`);
console.log('========================\n');