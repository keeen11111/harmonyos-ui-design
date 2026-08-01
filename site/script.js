const appType = document.querySelector("#appType");
const focusSelect = document.querySelector("#focus");
const themeMode = document.querySelector("#themeMode");
const promptOutput = document.querySelector("#promptOutput");
const copyPrompt = document.querySelector("#copyPrompt");

const deviceLabels = {
  phone: "手机",
  foldable: "折叠屏",
  tablet: "平板",
  pc: "PC/自由窗口"
};

function selectedDevices() {
  return [...document.querySelectorAll('input[name="device"]:checked')]
    .map((input) => deviceLabels[input.value])
    .join("、") || "手机";
}

function buildPrompt() {
  const app = appType.value;
  const devices = selectedDevices();
  const focus = focusSelect.value;
  const theme = themeMode.value;

  return `Use $harmonyos-ui-best to design and optimize a ${app}.

目标设备：${devices}
输出重点：${focus}
主题要求：${theme}

请给出：
1. App 目标、入口页面、导航模型和页面空间模型；
2. 首屏层级、内容锚点、组件结构和完整状态；
3. HarmonyOS Symbol / 官方图标库 / 自有图标的匹配表；
4. 亮色与深色模式的语义 token、材质和状态规则；
5. 手机、折叠屏、平板和宽屏窗口的布局切换规则；
6. ArkUI / DevEco Studio 实现要点与验证清单。

不要复制华为品牌资产、官方 App 图标、完整截图布局或营销素材，只吸收可迁移的 UI 原则。`;
}

function updatePrompt() {
  promptOutput.textContent = buildPrompt();
}

async function copyText(text, button) {
  const previous = button.textContent;
  button.textContent = "已复制";
  button.disabled = true;

  try {
    await navigator.clipboard.writeText(text);
  } catch {
    button.textContent = "复制失败";
  } finally {
    window.setTimeout(() => {
      button.textContent = previous;
      button.disabled = false;
    }, 1400);
  }
}

document.querySelectorAll(".copy-button[data-copy]").forEach((button) => {
  button.addEventListener("click", () => copyText(button.dataset.copy, button));
});

document.querySelectorAll("select, input").forEach((control) => {
  control.addEventListener("change", updatePrompt);
});

copyPrompt.addEventListener("click", () => copyText(promptOutput.textContent, copyPrompt));

updatePrompt();
