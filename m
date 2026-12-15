Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09D2606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kc974ZA5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D92010FCF8;
	Tue, 15 Dec 2026 09:45:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 278C110FCF3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 09:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797327841; x=1828863841;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=/myrvWIzRHDXGHPDwPzb4XxK70VI1xmJzjMJht6OtNI=;
 b=kc974ZA5nFjcH9ORkXXbh/iQbq3jZopo4e7JEipC9UAUpJxvFLT89zxN
 ScalIOqTgMilJoRyVUFWlu7ps1Bcn26/ErQk2GWb8fu0g43piuCtzl1aQ
 I3sPU0GDx3kxGA+OObT+Q7yLA58YaWpW/LMhN6ricFOA6SPK9H1YGP5ra
 t5T4bar2gJulBhmsXOPQUIuC5oIpqutYFDv2MWQ/Lr2YaFbyhUVzqA6hl
 ZpU5cuQVDyZhMfbJ1EZAgTY6b9myxGuryc9KGb9eh4i+XZ9swAzG6sltK
 fOPZReqEWO0vW3zLjWH7q+xJrPqp/hpe3t/ratxuOjQk0q9WyPPiEMtLR A==;
X-CSE-ConnectionGUID: zO4X7tfgSJa+iXMAekkGxQ==
X-CSE-MsgGUID: zaJXxO3sT4So7GY3wi1psA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6312888"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6312888"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:44:01 -0800
X-CSE-ConnectionGUID: kt9pSMNzSjWIjtuMz2l+Yw==
X-CSE-MsgGUID: lwb1DtdaSUmFl/VcWweaNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17017280"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:44:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:44:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 01:44:00 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.26) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:44:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mtattu6MKNy19mbwwytWpuAvh7hxuWrQ7X0lhtfkOx0Mx5Aspj5kasoG2l+aawNGq+78UwYRr4DCG/NgqoACeVZGFcpqNsVtJOjN/exRz+H7j3wwqvArEKwS7FMam0UvngvKra3/aj8HtseaU1nD91L2E/6Ne1W/xYFu7tHdFel/KpLfO8vuQDdzIkQA4flQ9JvgYyx6Ld2RQyuQxowEpwEoV2ROmeNf4e1IZXXCs/I9fRUDhL08LUCf968z3oIDJnGS54GDyxD0UV6Uh5F+E1s3IIztHVCt9IDaDuSX9mNUKRiN65cTroDd6dmFh44W1STiO6bX3u2wS0grDN+8gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/myrvWIzRHDXGHPDwPzb4XxK70VI1xmJzjMJht6OtNI=;
 b=x2fcq4R2cfnoJHjmUPX0NIatPtpiSucXxY1rJ70hHpBsN5RtckwnEBm7gNfDSyCRF6+YiSAyLIA9baKF+aoUg/HEwp0nlAo9OoyJ6btb7gAFQ7SMCYhcnv7967nCqOWBPfLy9d72xdFriOnsoTuCGjuq4ErR+/APt4p+HUm1BLZfInOd1eDc63Ao6MtP9SQiZl/H/fZ8QIfEaywTqRdBAYkwg/cfBkeheM3C/ohuc+dbGyivOjUsiimhVvBRMCjRo8q/hQ3pOXMotMZW9OEL7rlj49Ig72v4UzpTbAhRgjxvJqIKdP5rV9uh4SvjLUnioyAyckiZf7qPbeg6iUh5PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by IA3PR11MB9254.namprd11.prod.outlook.com
 (2603:10b6:208:573::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Tue, 15 Dec
 2026 09:43:58 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 09:43:57 +0000
Date: Tue, 15 Dec 2026 09:43:47 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 10/12] tools/gputop: integrate i915 and xe PMU
 engine monitoring
Message-ID: <v4xtljlvglawlhvq2skjxvdeglahtuv2onz4lucu45h33cakc4@5a4bdwo6izft>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <184671b4c8a2f0283398521fb7b498d9b4f03e0a.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <184671b4c8a2f0283398521fb7b498d9b4f03e0a.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU2PR04CA0328.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5::33) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|IA3PR11MB9254:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c7eba20-a6ce-461c-5156-08df5a8ff0cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|5023799004|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: FkX1TaobPBGDPg+HRg0642YCkTFMqAnn9pN0J7vNVb3aQmr+Uq5L52PbHO4/P2XXNSq4ThuPzwpgIPR/oWacaBoeYmw7SVksVxgXot3hEbh3nCnfGfRF73XtxwPsbtSYvy3LsNNykBJpV8A08QPOAQNz1rerUt9Oeqpp1iUWepY+oX6i0rmPnyr85d/Hu9i5Xu0PQSbrK8xkdoeM44MxlTWHrW5GzVdPpLG6wHIKg5YWOhwCalyvj42zMNiCIPjO+MPy2h0hJ+OTtcTiaCIqA52TEZA9aEV2Y8teuTO6NpF5U12itl3oMhhHs4oDB+yooZerR4JS8beu4+c3zaUWWro97TtJao58LEN51H7FKaYmmHNDUpZmHAw/Llmm0p+ME8T2qU1jiXrTPuNyAmcI56MCxL/C0+SDYlmFylxePZPo7O5UTpQ0+SUNpIAL6EF8O1hvfffQNN6Pm5/gtqj0BSR3W1bhaHdZcENNSJTKc/C9K1qel/oIGVUeRs1xEnyOZbXYC3BayicZu1FfrmX1pZKnVJ24P+aizEEWB3UUjdZG2eugzpzQwrxq5z+qfE7zUxW2ZKz4D/s2/xGVlJGTnpDWbTV4xfW2pu1KCnYqDx8twbR487TtFJ+4tOojQ2PsEYT65cdvX1KYUh2f2YuY9buBwRC/TIzOWzQhI1Ak7vE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmN4cWFKVlR0d3B0RXBydEFqbUs5bVFvSmN0VGZ2KzArcFB0dlhoZkxxK1d0?=
 =?utf-8?B?UG5rTFV3TjlwRkNUd1FBM3ZRZTR1OWg1cGJXVTlqNDZodERINTFIUFVIWE1L?=
 =?utf-8?B?TkNzQ053Y0Y1Y1BQbk1xMmJPSjFOcXNpUWRHOGN5RUd5N2F0N1ExZXJGT1RB?=
 =?utf-8?B?KzJKRGR3RmFuejZ0ekcxVWw4ZWtxM25xVmpSSnBseG1Ya1hqLzRXMyttam9L?=
 =?utf-8?B?NUZMUlBTTURMeGVlanpIUXpMc0p1NHFibFRRTUtwRnhmaktnQmNaUUs0Tjls?=
 =?utf-8?B?RWU0ODFZUGpaUjZDMmMzWXVkU3VYazlJUkhuTFJDR20ydXk0VzljdHg2aDdw?=
 =?utf-8?B?bUkwbDdjRXAxTmt5dFp4SzJtY1dyREpoQW9TcFQwTXozTkFjaWVCaS80TzlM?=
 =?utf-8?B?bXhFZkUvWlJ1QWV0OXBNNlZaTlU5eXlES3BQTlhoN09zOHNzd1ZMcWZQSlZI?=
 =?utf-8?B?a20xbFRTd1ZwTzU0ZHdjUVdWcmpCaVpybWtQWjRUWXA1MkNGeHN2VFdKNThn?=
 =?utf-8?B?ZHpTL3FwQ2F5Rmhnam5PaWVUeU1YWExuNFhjd2hMWTYvTlhjYXNQMjEvUG0x?=
 =?utf-8?B?OVdPYVdtMVpmQjU1cjNKcStaRUMvM2NUOUNNbkQyaHJxdEt5VEo3aXpWdVBT?=
 =?utf-8?B?Z2RtaVY0TTd0dGhkWmtsR1Z5TXJSeW1HdXQ3cFkxN0lYZ0wvZHcrcTBNQm5E?=
 =?utf-8?B?WGZlb3JEajc0VnlzSU1CVzBLbWpEbFdhNnYyc1lWRFptRTM3MFp4SFkrdWZH?=
 =?utf-8?B?UExtS2s3cVM1NHI0d3Q2dVk4S0JZRWdqK0wvZ0dXSHVhb1V4WjNtNEFjdkhZ?=
 =?utf-8?B?NnF3TXlmdUl3ODVtYW5uRkhoT3V2RnAvVDhZWXM3VDNuM0dIK2hZYmZmUllj?=
 =?utf-8?B?UEQyR3Qwd0hZaEJlSVVVUVJuSkJ1clltbTZEMDI2b1k4dTVtcldENzhvcVB5?=
 =?utf-8?B?aEQ5ZEtIWHR0SVRwTDkrQnZaQ3h0blYrbGsyb2RoRHlFdDBrMU5yV21lZmhv?=
 =?utf-8?B?c1NsRVdsV0s3eUhCalVVbmpzOC9uMElsV2pRZE1hU2lWTTdROTNLWFdoajhu?=
 =?utf-8?B?clV1bDJ0WkJPQTZyVUI1RmtDYWgzNC9rTDZEVnFYL3BRZmU2aVBBRDNDWG1o?=
 =?utf-8?B?L3lCNDNyYjM0N1grb294eHRUODV4ZGRxVGxNc2I5amxCdDNCMFFpcHJHb2gz?=
 =?utf-8?B?QzZNNmRkRXBXbHp3c2ptRHMyZXVJK1FDdTdnOUd6SVVSam1vd1VOeHFqaGhw?=
 =?utf-8?B?ZG82RXdrMllubS8xcC83eCsxYXhDazJHNFNEcXpveUp4QmJNak5aaHhpb3ZU?=
 =?utf-8?B?NEh3UjZWTEdWcGlIMzB1K0Fsd1hVYTRicWdWUkZLZlByUUpEQ0tmNzNYNXJX?=
 =?utf-8?B?MjRSaGtMZzZ5Q05ScmRBcEY2WWdPaGhYNnhEaVE1QTBack1KbkpJU3Y3T2dK?=
 =?utf-8?B?UlZtTkY4L3ZBYXJSTE1XR2FSQzNtVmN0Yis0QlMrOEtWVFZLMDlpdTUzRlI1?=
 =?utf-8?B?bGpZMVRCOHNQT3pFZFBzZjZtZ05McHg1MGFDQ2dUK2QxUlJ6SGNtRERRRFp1?=
 =?utf-8?B?SFl5RUlYRDBJK1RjUlBjQS82MG9VQy9HeEoyOVFPMW9OWVRZKzBIT0ZOSzlO?=
 =?utf-8?B?MkJ0bXp4eG9veG5LaElIVERmRU56aWpMdUxCdG41NFB6NEZXL1RxZzNpQkNL?=
 =?utf-8?B?bG5zZWlxRmJjbmUzdUoyN1Z4T2prL1pMMk1FZDNVUW96aUpVRHNkcVBDZWJM?=
 =?utf-8?B?UCt4YU04UWo4cGZoWE11aU00cmZrazZnZnlEaHYzaHJ6WGNxc3o2Qk5JNE9k?=
 =?utf-8?B?WjVIN091Sm1Ma2xFbG1aMWlRa2daNUg5Mk1Td1l5TDNwamg1QkZOZGJLZzJ6?=
 =?utf-8?B?WkI3OEpQN3ZBQ1dSMGtpVTd6dDdCcVVTcUJqSkdydHBMZjV0cHhGNERFcHVR?=
 =?utf-8?B?OU9CR3VHdis2VzBMejNhQ0lIQkNvcW9UTXBsRGRBZjFuSWdwSndwUzM0YnJD?=
 =?utf-8?B?YVlOTE9FR1NPd0tRMVM5NUNqbzFiOS93OWNWSE5YUFlrR01NOFEvVFVTVWt6?=
 =?utf-8?B?NWZpdVVlT2RmSHc4RWZ3bU1adHRhNndiWm4zb2lva0ZyaGtOQ3poQTJRMkdH?=
 =?utf-8?B?eERzR0hwZzJuSzFzMHhqQmxmcVlaY2Y4Q01FakFvVGFPcTI2QjdUcERUQWFo?=
 =?utf-8?B?eXJrQkZveExBWkNsUVVjeWRNVHQ4bnhsZEgzcWQrYkRFUERuZTY0Z0ZlV2JD?=
 =?utf-8?B?QUFHRDRXcWhvN2JEdTdha1RiRHE1Tmh1bHdlS2FuQ3IxTWNKZ0JPMDFsWS9H?=
 =?utf-8?B?K0dlekNwVnBEdjIrZGpiRlBEbTk3NDZ4Q3Y2MjhtZUF6dlpuU0R6aEdocnJG?=
 =?utf-8?Q?pPOu6O5S0TeFMtw8=3D?=
X-Exchange-RoutingPolicyChecked: aZsaSoLV+gjxX4uAdAM0gvvQrUGMHCHcU6FmCvcE60euqR/j0oUs6kT52eMqxRL1jBiTDYAaKuDn6gMAyEr9V/g9/mzQEvkri3EHEpKi55D8x/NCb+x5Z96m9MF2xKndxX/OW7YsFJN1rtMgwStSZVmAuE+LXDNk2jL2yeII7Cu0XnmkQi/Qmun1+EDnJif4ryVQctwAtSRcI+i8DvjnVbWTmkj6Rx1cc39iEyh5qXFMNZ0va7nd9N7TXJGwncDTRsyyEmj8496vuLBmiVr0u5kFSVwzws+bRWta/F6skLpU8nyU/la/QoQiLYQqV5Zk4zwpAeb+09WggnEMYhxn+g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c7eba20-a6ce-461c-5156-08df5a8ff0cf
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:43:57.9005 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iJVkBQ1HoJFar66X5Ke6NZt1I2iyU5oVxqrrahfGEp8Z/naig2azIbjF8CQ/HXodBGsYFTh+e00y3NxA47GbqUt4vndCCiPeEyj+j502fJM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9254
X-OriginatorOrg: intel.com
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:34 +0100, Sebastian Brzezinka wrote:
> Wire the i915 and xe PMU backends into the main gputop display loop.
> Rename intel_driver_type/is_intel_device to gputop_driver_type/
> gputop_is_intel_device to avoid symbol conflicts with drmtest.h, and
> drop the local print_percentage_bar(), n_spaces(), bars[], ARRAY_SIZE
> and ANSI_HEADER/ANSI_RESET in favour of the shared definitions.
> 
> Add per-driver device_operations dispatch tables (i915_ops, xe_ops)
> and pmu_devices_init(), which discovers devices via
> igt_device_card_match_all() and initializes each one. Failures to
> allocate, populate or open the PMU of a device are reported once on
> stderr, and such a device is not sampled or drawn afterwards. main()
> seeds an initial PMU sample before the display loop, samples and prints
> engine busyness each iteration, and cleans up PMU resources on exit.
This change is quite large, you could split the renaming and
introducing new stuff into separate patches.

> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop.c | 210 +++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 149 insertions(+), 61 deletions(-)
> 
> diff --git a/tools/gputop.c b/tools/gputop.c
> index fb1ee0fcf..de7d50488 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -30,59 +30,22 @@
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
>  #include "igt_profiling.h"
> +#include "igt_device_scan.h"
> +#include "igt_gputop.h"
> +#include "gputop/i915_gputop.h"
> +#include "gputop/xe_gputop.h"
>  
>  enum utilization_type {
>  	UTILIZATION_TYPE_ENGINE_TIME,
>  	UTILIZATION_TYPE_TOTAL_CYCLES,
>  };
>  
> -enum intel_driver_type {
> -	INTEL_DRIVER_I915,
> -	INTEL_DRIVER_XE,
> -	INTEL_DRIVER_UNKNOWN,
> +enum gputop_driver_type {
> +	GPUTOP_DRIVER_I915,
> +	GPUTOP_DRIVER_XE,
> +	GPUTOP_DRIVER_UNKNOWN,
>  };
>  
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> -
> -static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
> -
> -#define ANSI_HEADER "\033[7m"
> -#define ANSI_RESET "\033[0m"
> -
> -static void n_spaces(const unsigned int n)
> -{
> -	unsigned int i;
> -
> -	for (i = 0; i < n; i++)
> -		putchar(' ');
> -}
> -
> -static void print_percentage_bar(double percent, int max_len)
> -{
> -	int bar_len, i, len = max_len - 1;
> -	const int w = 8;
> -
> -	len -= printf("|%5.1f%% ", percent);
> -
> -	/* no space left for bars, do what we can */
> -	if (len < 0)
> -		len = 0;
> -
> -	bar_len = ceil(w * percent * len / 100.0);
> -	if (bar_len > w * len)
> -		bar_len = w * len;
> -
> -	for (i = bar_len; i >= w; i -= w)
> -		printf("%s", bars[w]);
> -	if (i)
> -		printf("%s", bars[i]);
> -
> -	len -= (bar_len + (w - 1)) / w;
> -	n_spaces(len);
> -
> -	putchar('|');
> -}
> -
>  /* Detect if driver is bound to the device */
>  static bool is_bound(dev_t rdev, const char *driver_name)
>  {
> @@ -111,24 +74,24 @@ static bool is_bound(dev_t rdev, const char *driver_name)
>  }
>  
>  /* Detect if this is an Intel device (i915 or Xe) */
> -static bool is_intel_device(dev_t rdev)
> +static bool gputop_is_intel_device(dev_t rdev)
>  {
>  	return is_bound(rdev, "i915") || is_bound(rdev, "xe");
>  }
>  
>  /* Detect Intel driver variant */
> -static enum intel_driver_type detect_intel_driver(dev_t rdev)
> +static enum gputop_driver_type detect_intel_driver(dev_t rdev)
>  {
>  	if (is_bound(rdev, "xe"))
> -		return INTEL_DRIVER_XE;
> +		return GPUTOP_DRIVER_XE;
>  	else if (is_bound(rdev, "i915"))
> -		return INTEL_DRIVER_I915;
> +		return GPUTOP_DRIVER_I915;
>  
> -	return INTEL_DRIVER_UNKNOWN;
> +	return GPUTOP_DRIVER_UNKNOWN;
>  }
>  
>  /* Count the number of GTs by checking which gt* directories exist */
> -static int get_num_gts(dev_t rdev, enum intel_driver_type driver_type)
> +static int get_num_gts(dev_t rdev, enum gputop_driver_type driver_type)
>  {
>  	char path[256];
>  	struct stat st;
> @@ -136,7 +99,7 @@ static int get_num_gts(dev_t rdev, enum intel_driver_type driver_type)
>  
>  	/* Check for gt0, gt1, gt2, etc. up to a reasonable maximum */
>  	for (int i = 0; i < 8; i++) {
> -		if (driver_type == INTEL_DRIVER_XE)
> +		if (driver_type == GPUTOP_DRIVER_XE)
>  			/* For Xe, all GTs are under tile0 */
>  			snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/device/tile0/gt%d",
>  				 major(rdev), minor(rdev), i);
> @@ -179,12 +142,12 @@ static char *get_intel_frequencies(dev_t rdev)
>  	char gt_info[64];
>  	int num_gts;
>  	int gt;
> -	enum intel_driver_type driver_type;
> +	enum gputop_driver_type driver_type;
>  	bool first = true;
>  
>  	/* Detect Intel driver variant */
>  	driver_type = detect_intel_driver(rdev);
> -	if (driver_type == INTEL_DRIVER_UNKNOWN)
> +	if (driver_type == GPUTOP_DRIVER_UNKNOWN)
>  		return NULL;
>  
>  	/* Get GT count from sysfs */
> @@ -199,7 +162,7 @@ static char *get_intel_frequencies(dev_t rdev)
>  		bool has_cur = false, has_act = false;
>  
>  		/* Read requested frequency */
> -		if (driver_type == INTEL_DRIVER_XE)
> +		if (driver_type == GPUTOP_DRIVER_XE)
>  			snprintf(freq_path, sizeof(freq_path),
>  				 "/sys/dev/char/%u:%u/device/tile0/gt%d/freq0/cur_freq",
>  				 major(rdev), minor(rdev), gt);
> @@ -211,7 +174,7 @@ static char *get_intel_frequencies(dev_t rdev)
>  		has_cur = read_freq_value(freq_path, &cur_freq);
>  
>  		/* Read actual frequency */
> -		if (driver_type == INTEL_DRIVER_XE)
> +		if (driver_type == GPUTOP_DRIVER_XE)
>  			snprintf(freq_path, sizeof(freq_path),
>  				 "/sys/dev/char/%u:%u/device/tile0/gt%d/freq0/act_freq",
>  				 major(rdev), minor(rdev), gt);
> @@ -246,7 +209,7 @@ static char *get_intel_frequencies(dev_t rdev)
>  static char *get_frequencies(dev_t rdev)
>  {
>  	/* Check for Intel devices (i915/Xe) */
> -	if (is_intel_device(rdev))
> +	if (gputop_is_intel_device(rdev))
>  		return get_intel_frequencies(rdev);
>  
>  	return NULL;
> @@ -302,7 +265,7 @@ print_client_header(struct igt_drm_client *c, int lines, int con_w, int con_h,
>  		ret = printf("%s (%s)", node, c->driver);
>  	}
>  
> -	n_spaces(con_w - ret);
> +	igt_gputop_n_spaces(con_w - ret);
>  
>  	if (lines++ >= con_h)
>  		return lines;
> @@ -334,9 +297,9 @@ print_client_header(struct igt_drm_client *c, int lines, int con_w, int con_h,
>  			if (pad < 0 || spaces < 0)
>  				continue;
>  
> -			n_spaces(pad);
> +			igt_gputop_n_spaces(pad);
>  			printf("%s", name);
> -			n_spaces(spaces);
> +			igt_gputop_n_spaces(spaces);
>  			len += pad + name_len + spaces;
>  		}
>  	}
> @@ -473,7 +436,7 @@ print_client(struct igt_drm_client *c, struct igt_drm_client **prevc,
>  		if (pct > 100.0)
>  			pct = 100.0;
>  
> -		print_percentage_bar(pct, *engine_w);
> +		igt_gputop_print_percentage_bar(pct, *engine_w);
>  		len += *engine_w;
>  	}
>  
> @@ -623,12 +586,84 @@ static void sigint_handler(int sig)
>  	stop_top = true;
>  }
>  
> +static const struct device_operations i915_ops = {
> +	.gputop_init   = i915_gputop_init,
> +	.init_engines  = i915_populate_engines,
> +	.pmu_init      = i915_pmu_init,
> +	.pmu_sample    = i915_pmu_sample,
> +	.print_engines = i915_print_engines,
> +	.clean_up      = i915_clean_up,
> +};
> +
> +static const struct device_operations xe_ops = {
> +	.gputop_init   = xe_gputop_init,
> +	.init_engines  = xe_populate_engines,
> +	.pmu_init      = xe_pmu_init,
> +	.pmu_sample    = xe_pmu_sample,
> +	.print_engines = xe_print_engines,
> +	.clean_up      = xe_clean_up,
> +};
> +
> +static void pmu_devices_init(struct gputop_driver *drv,
> +			     const struct device_operations *ops,
> +			     const char *filter, size_t instance_size)
> +{
> +	struct igt_device_card *cards;
> +	int n;
This name could be more descriptive: "num_cards" for example.

> +
> +	n = igt_device_card_match_all(filter, &cards);
> +	if (n <= 0)
> +		return;
> +
> +	drv->instances = calloc(n, instance_size);
> +	if (!drv->instances) {
> +		free(cards);
> +		return;
> +	}
> +
> +	drv->len = n;
> +
> +	for (int i = 0; i < n; i++) {
> +		struct igt_device_card *card = malloc(sizeof(*card));
> +
> +		if (!card) {
> +			fprintf(stderr,
> +				"gputop: failed to allocate card info for device %d\n",
> +				i);
> +			continue;
I am wondering if keeping incomplete data upon failure to malloc
one of the objects is better than erroring out the app.
If memory pressure is that high, then later allocations would
also be failing.
 
> +		}
> +
> +		*card = cards[i];
> +		ops->gputop_init(drv->instances, i, card);
> +
> +		if (!ops->init_engines(drv->instances, i)) {
> +			fprintf(stderr,
> +				"gputop: failed to populate engines for device %d: %s\n",
> +				i, strerror(errno));
> +			continue;
> +		}
> +
> +		if (ops->pmu_init(drv->instances, i) < 0) {
> +			void *inst = (char *)drv->instances + i * instance_size;
> +
> +			fprintf(stderr, "gputop: failed to init PMU for device %d\n", i);
> +			/* No PMU, nothing to sample: drop the device */
> +			ops->clean_up(inst, 1);
> +			memset(inst, 0, instance_size);
> +		}
> +	}
> +
> +	drv->device_present = true;
> +	free(cards);
> +}
> +
>  int main(int argc, char **argv)
>  {
>  	struct gputop_args args;
>  	unsigned int period_us;
>  	struct igt_profiled_device *profiled_devices = NULL;
>  	struct igt_drm_clients *clients = NULL;
> +	struct gputop_driver i915_drv = {}, xe_drv = {};
>  	int con_w = 80, con_h = 50;
>  	int ret;
>  	long n;
> @@ -660,6 +695,28 @@ int main(int argc, char **argv)
>  
>  	igt_drm_clients_scan(clients, NULL, NULL, 0, NULL, 0);
>  
> +	/* Discover and initialise PMU-based per-engine monitoring. */
> +	pmu_devices_init(&i915_drv, &i915_ops,
> +			 "device:driver=i915,card=all",
> +			 sizeof(struct i915_gputop));
> +	pmu_devices_init(&xe_drv, &xe_ops,
> +			 "device:driver=xe,card=all",
> +			 sizeof(struct xe_gputop));
> +
> +	/* Seed initial PMU samples so the first display has valid deltas. */
> +	for (int di = 0; di < i915_drv.len; di++) {
> +		struct i915_gputop *s = (struct i915_gputop *)i915_drv.instances + di;
> +
> +		if (s->pmu_device_obj)
> +			i915_ops.pmu_sample(i915_drv.instances, di);
> +	}
> +	for (int di = 0; di < xe_drv.len; di++) {
> +		struct xe_gputop *s = (struct xe_gputop *)xe_drv.instances + di;
> +
> +		if (s->pmu_device_obj)
> +			xe_ops.pmu_sample(xe_drv.instances, di);
> +	}
> +
>  	while ((n != 0) && !stop_top) {
>  		struct igt_drm_client *c, *prevc = NULL;
>  		int i, engine_w = 0, lines = 0;
> @@ -670,6 +727,28 @@ int main(int argc, char **argv)
>  		update_console_size(&con_w, &con_h);
>  		clrscr();
>  
> +		/* Sample and display PMU engine busyness per device. */
> +		for (int di = 0; di < i915_drv.len && lines < con_h; di++) {
> +			struct i915_gputop *s =
> +				(struct i915_gputop *)i915_drv.instances + di;
> +
> +			if (!s->pmu_device_obj)
> +				continue;
> +			i915_ops.pmu_sample(i915_drv.instances, di);
> +			lines = i915_ops.print_engines(i915_drv.instances, di,
> +						       lines, con_w, con_h);
> +		}
> +		for (int di = 0; di < xe_drv.len && lines < con_h; di++) {
> +			struct xe_gputop *s =
> +				(struct xe_gputop *)xe_drv.instances + di;
> +
> +			if (!s->pmu_device_obj)
> +				continue;
> +			xe_ops.pmu_sample(xe_drv.instances, di);
> +			lines = xe_ops.print_engines(xe_drv.instances, di,
> +						     lines, con_w, con_h);
If both i915 and Xe devices are present, then you overwrite the
"lines" set by i915 block.

> +		}
> +
>  		if (!clients->num_clients) {
>  			const char *msg = " (No GPU clients yet. Start workload to see stats)";
>  
> @@ -702,6 +781,15 @@ int main(int argc, char **argv)
>  
>  	igt_drm_clients_free(clients);
>  
> +	if (i915_drv.device_present) {
> +		i915_ops.clean_up(i915_drv.instances, i915_drv.len);
> +		free(i915_drv.instances);
> +	}
> +	if (xe_drv.device_present) {
> +		xe_ops.clean_up(xe_drv.instances, xe_drv.len);
> +		free(xe_drv.instances);
> +	}
> +
>  	if (profiled_devices != NULL) {
>  		igt_devices_configure_profiling(profiled_devices, false);
>  		igt_devices_free_profiling(profiled_devices);
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
