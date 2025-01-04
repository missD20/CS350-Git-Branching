all: wordCounter.jar

wordCounter.jar: bin/edu/odu/cs/MostCommonWords.class bin/edu/odu/cs/WordCount.class bin/edu/odu/cs/WordCounter.class bin/edu/odu/cs/WordFilter.class
	cd bin; jar --create --file ../$@ .

bin/edu/odu/cs/%.class: src/main/java/edu/odu/cs/%.java
	javac -g -cp bin:src/main/java -sourcepath src/main/java -d bin $<

clean:
	-rm -rf bin *.jar 

test: wordCounter.jar src/test/data/war-and-peace.txt
	java -cp wordCounter.jar edu.odu.cs.MostCommonWords 20 src/test/data/war-and-peace.txt

