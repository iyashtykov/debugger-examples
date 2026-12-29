'use strict'
const readline = require('readline')

const rl = readline.createInterface({ input: process.stdin, output: process.stdout })
rl.question('Name and age: ', function (answer) {
  const parts = answer.split(' ')
  const next = Number(parts[1]) + 1
  console.log(parts[0] + ' will be ' + next) // BREAKPOINT 1
  rl.close()
})
