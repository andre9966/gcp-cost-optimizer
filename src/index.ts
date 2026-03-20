// GCP Cost Optimizer - TypeScript variant
interface Instance {
  name: string;
  machineType: string;
  status: string;
  zone: string;
}

async function getInstances(projectId: string): Promise<Instance[]> {
  console.log(`Fetching instances for ${projectId}`);
  return [];
}

async function main() {
  const projectId = process.argv[2] || 'my-project';
  const instances = await getInstances(projectId);
  console.log(`Found ${instances.length} instances`);
}

main();
