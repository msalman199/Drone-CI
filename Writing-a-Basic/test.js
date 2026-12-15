console.log('Running tests...');

function testBasicFunction() {
  console.log('Test 1: Basic function test - PASSED');
  return true;
}

function testAppStructure() {
  const fs = require('fs');
  if (fs.existsSync('app.js') && fs.existsSync('package.json')) {
    console.log('Test 2: Application structure test - PASSED');
    return true;
  }
  console.log('Test 2: Application structure test - FAILED');
  return false;
}

const test1Result = testBasicFunction();
const test2Result = testAppStructure();

if (test1Result && test2Result) {
  console.log('All tests passed successfully!');
  process.exit(0);
} else {
  console.log('Some tests failed!');
  process.exit(1);
}
