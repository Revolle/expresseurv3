#ifndef DEF_MUSICXMLSCORE

#define DEF_MUSICXMLSCORE

struct spos { unsigned int x1, y1, x2, y2; };
struct sfpos { float x1, y1, x2, y2; };
struct sposly { unsigned int line, column; };
class cposnote
{
public:
	bool empty;
	sposly ply = { 0,0 } ;
	spos png = { 0,0,0,0 };
	sfpos pdf = { 0,0,0,0 };;
	unsigned int page = 0;
};


class musicxmlscore
	: public viewerscore
{

public:
	musicxmlscore(wxWindow *parent, wxWindowID id , bool log = false ) ;
	~musicxmlscore();

	void onPaint(wxPaintEvent& event);
	void OnLeftDown(wxMouseEvent& event);
	bool isOk();
	void cleanDir(wxString dir, wxString masks);
	static void cleanOldCache(int nbDayCache);

	void xmlProcessScore();
	void xmlProcessPartList(wxXmlNode *xmlParentIn, wxXmlNode *xmlParentOut);
	wxXmlNode *GetXmlPath(wxXmlNode *parent, const wxString name, wxString *content);
	bool getScorePosition(int *absolute_measure_nr, int *measure_nr, int *repeat , int *beat, int *t);

	bool setPlayVisible(wxString sin);

	void initRecordPlayback();
	void initPlayback();
	void recordPlayback(wxLongLong time, int nr_device, int type_msg, int channel, int value1, int value2);
	bool playback();
	wxString getPlayback();
	
	virtual bool displayFile(wxSize sizeClient);
	virtual bool setFile(const wxFileName &lfilename);
	virtual int getTrackCount();
	virtual wxString getTrackName(int trackNr);
	virtual void setPosition(int pos, bool playing);
	virtual void zoom(int) {} ;
	virtual void gotoPosition(wxString gotovalue);
	virtual void gotoNextPage(bool forward);

private:
	wxWindow *mParent;
	wxFileName xmlName;
	musicxmlcompile *xmlCompile = NULL;
	bool xmlExtractXml(wxFileName f);
	bool newLayout(wxSize sizeClient);
	wxString getNamePage(int pageNr);

	bool docOK = false ;
	int nrChord;

	bool lily_def_xml = true ;

	int prevPos = -1;
	bool prevPlaying = true;
	bool forceRedraw = false; // set by a click, consumed by setPosition

	int totalMeasures = 0;
	int totalStaves = 0;
	int totalPages = 0;;
	int currentPos = 0;

	wxSize sizePage;
	wxRect buttonPage;
	wxRect prevRectPos, currentRectPos;
	bool currentPlaying;
	bool prevNrOrnament = false ;
	int currentPageNr = 0 ;
	int currentPageNrPartial = -1 ;
	bool currentTurnPage = true ;
	wxString lilypos, expresseurpos , lilysrc;

	bool readlilypos();
	bool readlilypdf(uint32_t page , uint32_t xpng, uint32_t ypng);
	bool readpngsize(uint32_t* xpng, uint32_t* ypng);
	bool readlilypond();
	bool readPos();
	bool setCursor(int nrEvent, bool playing, bool redraw);
	bool setPage( int pageNr, bool turnPage, bool redraw);
	bool drawPage( int pageNr, bool turnPage);
	void drawAnnotations(wxDC& dc, int pageNr);
	double staffSize = 35.0; // height of a staff, in pixels, for the current zoom
	double staffSizeNormal = 35.0; // height of a staff, in pixels, for the zoom "normal"
	void fadePages(int middle, int width);
	wxBitmap scoreBitmap ;
	int prev_absolute_measure_nr = NULL_INT;

	void crc_init();
	std::uint64_t crc_cumulate_file(wxString fname);
	std::uint64_t crc_cumulate_string(wxString buf);

	std::vector <cposnote> lposnotes;

	bool  logLilypond = false;

	wxDECLARE_EVENT_TABLE();

};

#endif
