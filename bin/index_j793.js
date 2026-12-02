// roblox-cheatmenu-new — state dump (amgz-1dffeb)
const TOPICS = ["lua-executor", "script-hub", "skin-swap"];

export async function active(flagsUrl = "flags.json") {
  const res = await fetch(flagsUrl);
  const flags = await res.json();
  return TOPICS.filter((t) => flags[t]);
}

active().then((list) => console.log("[amgz-1dffeb]", list.join(", ")));
