import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Button, LabeledList, NoticeBox, ProgressBar, Section, Stack } from 'tgui-core/components';

type Movement = {
  id: number;
  name: string;
  unlocked: boolean;
  randomOnly: boolean;
};

type Data = {
  qi: number;
  qiMax: number;
  heat: number;
  level: number;
  selectedMovement: number;
  explanationMovement: number;
  explanation: string;
  movements: Movement[];
};

export const VastEndlessOcean = (props) => {
  const { act, data } = useBackend<Data>();

  return (
    <Window title="Vast Endless Ocean Bladeworks" width={620} height={680}>
      <Window.Content scrollable>
        <Section title="Bladework Status">
          <LabeledList>
            <LabeledList.Item label="Qi">
              <ProgressBar value={data.qi} minValue={0} maxValue={data.qiMax}>
                {data.qi} / {data.qiMax}
              </ProgressBar>
            </LabeledList.Item>
            <LabeledList.Item label="Heat">{data.heat}</LabeledList.Item>
            <LabeledList.Item label="Level">{data.level}</LabeledList.Item>
          </LabeledList>
        </Section>

        {data.explanationMovement > 0 && (
          <NoticeBox>
            <b>
              {data.explanationMovement}.{' '}
              {data.movements.find(
                (movement) => movement.id === data.explanationMovement,
              )?.name}
            </b>
            <br />
            {data.explanation}
          </NoticeBox>
        )}

        <Section title="Movements">
          {data.movements.map((movement) => (
            <Stack key={movement.id} align="center">
              <Stack.Item grow>
                {movement.id}. {movement.name}
                {movement.randomOnly
                  ? ' (random-only)'
                  : !movement.unlocked
                    ? ' (locked)'
                    : ''}
              </Stack.Item>
              <Stack.Item>
                <Button
                  icon="circle-question"
                  onClick={() =>
                    act('explain', { movement: movement.id })
                  }
                >
                  Explain
                </Button>
              </Stack.Item>
              <Stack.Item>
                <Button
                  selected={data.selectedMovement === movement.id}
                  disabled={
                    movement.randomOnly || !movement.unlocked
                  }
                  onClick={() =>
                    act('select', { movement: movement.id })
                  }
                >
                  Select
                </Button>
              </Stack.Item>
            </Stack>
          ))}
        </Section>
      </Window.Content>
    </Window>
  );
};
