Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE70606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PqYvHokL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7AC610E2CA;
	Thu, 10 Dec 2026 12:21:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF1E810E411
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796905143; x=1828441143;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=X9BgXha6fhWSROnDtGeLT9oaR+B9MdIHxTfOSjul0uI=;
 b=PqYvHokLxZbMpkizY/tkXvqyjU4BUw1f0UHl+CU6CM+f8SSGIhrqgtcB
 GuRbHUMsMfKnsNG/NcbSpHi6bnR1FFCYOYaFY56K84iYztEY2d7mMgzHm
 5F5O9i8oO+PqodHHB0nuLdTjNxQmTvfhNwZGlVjHO266mWQx7iUFpAByP
 f2fJRA7ZQRk34QKWXzFX0ZDoXb3BmO8BpXC3PV2hvC3Cg1pWV/HwGopch
 uNr7KXUdHKfFrZvtBn88GlbO0yxclCajRzM1309qaDX55yk5qQdOvYPxp
 uiGeCcLhn6ql6FHu5A9bPmE2daJ6R7Rz8y/gCvahZrMbUp+luHQeJz03U g==;
X-CSE-ConnectionGUID: wX4RpIKVRcy76p6f0kd6UA==
X-CSE-MsgGUID: KnrxHUxvTz+odmYHFf61Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5824595"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5824595"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:03 -0800
X-CSE-ConnectionGUID: E2TMkHOHTDG/T7ldV9v4ig==
X-CSE-MsgGUID: VM5t6MLCSv+Kupsl4EDUcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17299947"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:19:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:19:01 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:19:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cw8lRENqPjGMTydI1+BTgtBvcYczWULff3zKggUi9IoywmCtOO8L6QlM8aMfhH+nJefRPeW/DTuj4BWi57rJp8hV7LOojgTTl5VZb7FhEv7RBZvmiqTLxpCHPobx9Txv7lW1p+RxnXfMJZZAWU54uoaGY7P9al4Dn4dMnabiNmMxqtxEnXwULxB77KkIurkWyCFcDImCoQOo6mbfEE3YiwL5unjhuOALC5inCYSJyKDD2HUHk1NsXyl059Rfoz8iOnTLWbVZGjhdeVmVqz63mirMbwm3yuBXcdLHZh+3LfGlT/MQ0l1rZCdKWu2mBFyVTPO+9Oq6FJFpQ5e5SkDO1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X9BgXha6fhWSROnDtGeLT9oaR+B9MdIHxTfOSjul0uI=;
 b=kUSW/WBv68jcxkQrZvnpWOm+uXqs6VoKr22eP3AfYWgRuF6QZcdK+tVDzsDoDyv84/B+6CriEqqnjrz7ksPb8MXYb54uELwItJtyT/dj+JC69BM3zX5NIDqEe4JbtsKRT3lGkVnER9rkoLXzLld48h3wDSEQV/Smtg5VQ9vBkHfbHlWoIlAm217729L6QbLkXwjyFrrP4rJHU8fRLz+sJLxBwNaL7iP4QLUaMUILsG/bNkOpnG4fzE1a4b8lJ4370OagUc6mN1l+RfxYmsLRf16YijahPEmtrNaofr2GDB1W2OhCCsU2g165DAATH3QGLz1CaytHWZj1Wh48Ira02Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16) by DS6PR11MB9895.namprd11.prod.outlook.com
 (2603:10b6:8:460::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:18:59 +0000
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52]) by IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:18:59 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v2 1/3] lib/igt_macros: Add dependency-free header and
 use it for ARRAY_SIZE
Date: Thu, 10 Dec 2026 13:19:05 +0100
Message-ID: <53defe1f574bd44ef52230f24f01b6c21aa077c8.1796904868.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796904868.git.sebastian.brzezinka@intel.com>
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0058.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:337::15) To IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB787425:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 23736978-87ce-445c-27df-08df56b7c4bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|6133799003|261009223027099003|261021123027099003|3023799007|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|261022113327099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: sWF+7oDqxl8JQ+VaLufZKS3dPPDfYOmYNYEhcLqdary4KCFRpZ+UIhJM77bqoqNJUWIOveDFnfLMhy1peO3rUo67DXtCgsjxPB3H0gEi2pQDx2vxAofkipF2KCk9e/1KvUD6n9A3VhhuWpMwaE1tvvFK6KSvlZv+DmTP80IrCJL7AplLfup7hd2O2LRl7ptmA1573oSkAsayPvA+8fRNV89GPZNUmBDOjtbMQ47H/21fWUKUliWVlt9Xjyho1UEcFFmDLFzsBsEjth1bqIiCgMGNcoNM8NhZyORfxS1YFhUxplOXnuBwdE7IgKsGrwIdc8tTh0Cb+65mUrDRrFQMorkdn8vxSUUj2Xfi1o/uE69ObhfLytp/9RS1W5WMmeUrqvLBfq9RScadYFNmdHryEQrURxEwttUz9SNt4KyHGxA5cxT+qax9TcU6HXasqgc8i1F603/8sP1pzS+i6gs/2t1d6Gp0q8ugibhjZiW5Czhek7PQNg1egr8yP3CuDSeyIoz+0ZJxACBiUmOKaVrg/fZ7jy5GBurg/antwcgZhyzwy9+a8LdmXEC0CC8LXJ4NZuPTOZJeUmaB5cUqym0zcqLKjCgpSgqf4ZRqtVe7dns1XcpBV6/SQ+1Nv4GOxgZRh/qizqvR1Pov2x+Jeh6qTiIn7W9x8K1GQXw+vC/1HYc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB787425.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(3023799007)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(261022113327099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NGsxSjNubGVxWGNSVzlOaVFLWWM0R1VmQnVqZFRSeHJqZ2ZnM093QWltc1VC?=
 =?utf-8?B?ZkJjcithY2xnOTd3bEJpczl5eEM0cFpFdUxpOSthZE9iVlRYUm81MVV2UStz?=
 =?utf-8?B?end6eHJ3bmVLMFNjSXkwZ0hXcEVhY3JzTHdscWltc1hYMkMxV2ZzMlNmcmxS?=
 =?utf-8?B?RXY1NVhsd0s1WEQybElxNHFCbys1em8yclhKV0JEaTBkNHo2YkxyS1FYOU8w?=
 =?utf-8?B?eXB5N0grUThDSWpYV0JOS3AzWFk0YWpLUjIzU3pCRFE3R3RPMUtBV05TaDdV?=
 =?utf-8?B?Si9FcWhhUk82TUJsR0MvamtYMUM3UjRKcHJVOWZIVWYwTm1WZ3QvRS9KbUVS?=
 =?utf-8?B?MUtRU2V2ci9WN3EvNk8zSCs3MllxTStTeFZFcCtteURwUHo1UTVTN2tveFJq?=
 =?utf-8?B?bjkvYmtSRGpiWlRtMUtndWZ5MWNFT1NWeGRuRlNWS09DWTRJeUR5emduL0Nn?=
 =?utf-8?B?emFMWjlRQ282RTJ5dEV6MTVsYmQzRW03TTlPM0Z1L0JHMDFsN3ExMlNXc1NX?=
 =?utf-8?B?Z1o0MnpDRmZUVHk2SlZNN0JmblBTbzF5L1U2a1QxZXArWWZmQXczRUNFeUdy?=
 =?utf-8?B?WktZanU4SW5TZGxWWXNocFI4ZWQ4U0ZBdmxTN084ZkdOcnFzRjcvTzBOR3li?=
 =?utf-8?B?QnRKdC9PamZwTFBFVWNIUzJXQjRTWTRTYWU1MUJ3VDdacnhvejRpZ2lxL0oy?=
 =?utf-8?B?SEtaQVo1OXZJcHlNejRGQUVhWDBNRm5UQ2Jhd3VPZS9rYVZsUU5aN0w0cndN?=
 =?utf-8?B?NnBXSldQT21zcDcxcGJ1emhyUXJMYzZhdWdYM0xSWFBpaW1Hb3oxZmh0Q3cz?=
 =?utf-8?B?WmtEUzhvU1FkR2M0eFp3TXMrSGh3c3VKMndoU1FWOERiaUxGREpZMGEwajNm?=
 =?utf-8?B?OHlDdDZjUzFpNmphVTRHZVZidkNyc2hLOVVET1VCUnFYVGNLTmY3TWs0ZWs4?=
 =?utf-8?B?ZGdKQmw5RCtCOWhaNTg3a1c2NDJnaUwxZ245MktjTFgrbHFRck14QjVSbjU4?=
 =?utf-8?B?bVpoZFdEUExIWndIVVdETXNIUitpWGhKQ21USFN5dHhpU0VyMll2RzdBSXNl?=
 =?utf-8?B?ZTNrdjMzWUNRZFRnOUlKN0lWRnZia0J5Q0ZmS2VJVmtkb05QTGRWbS9hc1BU?=
 =?utf-8?B?RmFTOGlBWGdEU28xRTMrclUwWHVJNUwydmpzelJyVlJ5dGUySU5RL2JpQzhv?=
 =?utf-8?B?Qkp2UkozUWVwUWhpQm12Ulh0Nnd3bXJKZSs2RlRlUXJlZVNiT0p5VXFGdTFv?=
 =?utf-8?B?TlJuY0dTcktPVXFIYVZBdk1QRWtPbVNJMUVxM3p4TUNVaVIrSHlzd054ZXlP?=
 =?utf-8?B?RHJ1WUJRS2ErQ1BVY1JhMnoxTnNiMkdHNS9EaFdEQnh1WVo2bjhSMk5LM1Yy?=
 =?utf-8?B?VEx4czZSWmNhR08rcC9ZREJaOHY1dUF2K0JiZE93N25SbkY0UUxYaWVQNzNX?=
 =?utf-8?B?d25ZMXZQTFZxSzhGSkpleG1mZVE4dHN3QlRNNWQ2dGQ1NnkzaHErcncvWmty?=
 =?utf-8?B?b1IxYXBzK0EySkg3WXlvYzRWL1VGYmczUWVQVU5kTXJ6ZXFnL1A3RzlPWHoy?=
 =?utf-8?B?cVVZMzRxaW5nK0YxakxUajlBWitENkQ1TUg3S21BNVljcFJRVkdGdHFkZGFO?=
 =?utf-8?B?QldwQVdsbURVMGMyTW51bTlhL0YyNFI5K0hrd2o2cityZ3g2bGFSWjBjYVE0?=
 =?utf-8?B?b1lOV2JLaDBCMFhqRG91bU9CVlhvWU9BSnB5bjRrTDlPT0FWM0w4MEJ1empu?=
 =?utf-8?B?a2JDSjdGTG9XWVpDUktGU1crSXRlQ3lNSUNXRFpYYUZOam9Rb2JCdlBJOEtp?=
 =?utf-8?B?ZkMwRm9qSSt5YUtXME1YVUR4VG5nWi9ldlBwR0FhNzZ5R0N6TkpCcjBsczFn?=
 =?utf-8?B?K0MwK3hzWlRFdFp0MFRnbUNLaUliZG5mK3A4ZExlQzFUZkVRNUp4blBka0hn?=
 =?utf-8?B?QjJuYkNZQitvVTFiSWlIMDNPeEVGOGhCUU5BckVQL2IzVkR5aGlLYlk3VGVw?=
 =?utf-8?B?azFsL3hUaXc3ZnRlcXVXOUorMGFOeGt5dXUyM24xMUEyRWVFdVgzRzNBOXVj?=
 =?utf-8?B?ZVpDalEzK3B5eGFqNkY4OUNGTHprZ1NmRjhEbE5ORU53S0JOWHNZTVBzL293?=
 =?utf-8?B?aDBEZGRJWTVva2YvSXIza2lNbmJwUDJ5OUFsaWRnNkNTUDI3cG81aDg5RXBJ?=
 =?utf-8?B?TUF3WFA1Yi81dmFwU3hzbHpXbloyZ0hwbDlpblpOU1BDaWg2ak4xTWltdWkx?=
 =?utf-8?B?ME05WHFNSXZIQ2ljRWt0MnErSGdMVHlYdTl6cXlYeUJJQmZ6Qno3MEtBNlZa?=
 =?utf-8?B?Y3ZTQmd3OU9CVm1hNXE5bEdhekxrTmFpN08vVmdwZ2plektoMXhzbFdScHBu?=
 =?utf-8?Q?M2ZH6L4sx8ApzfrE=3D?=
X-Exchange-RoutingPolicyChecked: B5XtOw+/R8iUNcBKqurQ/rKIJwdUHvzNxF1rJVr2fBxJL12eBmIDlNQEhg/Oy2RZ1hMKBunFppLo0fUZ3JDYPUWOCZHeaAZ2crMuSLxpIWMB6RrRtWBTVdIt5av4YEmeI0iPPiXvOPg0oa7mqs64J03XACG07dS04PkP9uMmUe96Us3kLr1pN2lFYPsV1utVsFMC1/pU5N2DYfw6CSJ+XCbll3QlXkkhP0++3fUQ3w1rd6XHdEZnTk5izYMIB79tsA4U1aCucRTUwfsixrEemU18Hwpq5FGFmhHygH3m/jAIeGif99HA7miCi93toMIF1SfWDkScsL5B8CAMnmceIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 23736978-87ce-445c-27df-08df56b7c4bb
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB787425.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:18:59.0762 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vy/bWC/hnZskhuwb9uRu2cnKHhHz/uRS/WSON9v8NluM+y2kk3CuEoH3V1GC/siyjLLw5VTK0kL709ldv1ONCaeoxI0p40rkaVR6bB6pJBU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
Tools and small library objects that only need the macro have worked
around this by defining their own copy.

Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
ARRAY_SIZE() there.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 lib/drmtest.h                        |  9 +--------
 lib/i915/intel_decode.c              |  5 +----
 lib/i915/perf.c                      |  3 +--
 lib/i915/perf_data_reader.c          |  2 +-
 lib/igt_drm_clients.c                |  5 +----
 lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
 lib/igt_map.c                        |  3 +--
 lib/tests/igt_stats.c                |  3 +--
 lib/xe/xe_oa_data_reader.c           |  2 +-
 tests/amdgpu/amd_mem.c               |  6 ++----
 tools/cnl_compute_wrpll.c            |  2 +-
 tools/gputop.c                       |  3 +--
 tools/i915-perf/i915_perf_recorder.c |  2 +-
 tools/intel_gpu_top.c                |  3 +--
 tools/intel_reg_spec.h               |  6 ++----
 tools/skl_compute_wrpll.c            |  2 +-
 tools/skl_ddb_allocation.c           |  3 ++-
 17 files changed, 47 insertions(+), 40 deletions(-)
 create mode 100644 lib/igt_macros.h

diff --git a/lib/drmtest.h b/lib/drmtest.h
index 012de9dee..6e556df45 100644
--- a/lib/drmtest.h
+++ b/lib/drmtest.h
@@ -37,6 +37,7 @@
 #include <xf86drm.h>
 
 #include "igt_core.h"
+#include "igt_macros.h"
 
 int __get_drm_device_name(int fd, char *name, int name_size);
 
@@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
 
 unsigned int drm_get_chipset(int fd);
 
-/**
- * ARRAY_SIZE:
- * @arr: static array
- *
- * Macro to compute the size of the static array @arr.
- */
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
-
 /**
  * ALIGN:
  * @v: value to be aligned
diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
index 0b404ae53..330174b58 100644
--- a/lib/i915/intel_decode.c
+++ b/lib/i915/intel_decode.c
@@ -30,6 +30,7 @@
 #include <string.h>
 #include <xf86drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "intel_decode.h"
 
@@ -84,10 +85,6 @@ static char saved_s2_set = 0, saved_s4_set = 0;
 static uint32_t head_offset = 0xffffffff;	/* undefined */
 static uint32_t tail_offset = 0xffffffff;	/* undefined */
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
-#endif
-
 #define BUFFER_FAIL(_count, _len, _name) do {			\
     fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
 	    (_name), (_count), (_len));				\
diff --git a/lib/i915/perf.c b/lib/i915/perf.c
index 9eb1141d4..461501cc5 100644
--- a/lib/i915/perf.c
+++ b/lib/i915/perf.c
@@ -68,8 +68,7 @@
 #include "i915_perf_metrics_acmgt3.h"
 #include "i915_perf_metrics_mtlgt2.h"
 #include "i915_perf_metrics_mtlgt3.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#include "igt_macros.h"
 
 static int
 perf_ioctl(int fd, unsigned long request, void *arg)
diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
index 2272ae2c6..1a555589b 100644
--- a/lib/i915/perf_data_reader.c
+++ b/lib/i915/perf_data_reader.c
@@ -32,12 +32,12 @@
 
 #include <i915_drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "perf.h"
 #include "perf_data_reader.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
index 94e27f84b..5b7b9ba39 100644
--- a/lib/igt_drm_clients.c
+++ b/lib/igt_drm_clients.c
@@ -19,10 +19,7 @@
 
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
-#endif
+#include "igt_macros.h"
 
 /**
  * igt_drm_clients_init:
diff --git a/lib/igt_macros.h b/lib/igt_macros.h
new file mode 100644
index 000000000..546fb8d9a
--- /dev/null
+++ b/lib/igt_macros.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef IGT_MACROS_H
+#define IGT_MACROS_H
+
+/*
+ * Dependency-free helper macros.
+ *
+ * This header must stay free of any #include of other IGT or system headers
+ * so that tools and small library objects can use these helpers without
+ * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
+ * helpers belong here.
+ */
+
+/**
+ * ARRAY_SIZE:
+ * @arr: static array
+ *
+ * Macro to compute the number of elements of the static array @arr.
+ */
+#ifndef ARRAY_SIZE
+#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#endif
+
+#endif /* IGT_MACROS_H */
diff --git a/lib/igt_map.c b/lib/igt_map.c
index ffa1e6bea..e5e434aa8 100644
--- a/lib/igt_map.c
+++ b/lib/igt_map.c
@@ -35,10 +35,9 @@
 #include <assert.h>
 #include <stdlib.h>
 
+#include "igt_macros.h"
 #include "igt_map.h"
 
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
-
 /*
  * From Knuth -- a good choice for hash/rehash values is p, p-2 where
  * p and p-2 are both prime.  These tables are sized to have an extra 10%
diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
index f4c09e22f..f61ea94cf 100644
--- a/lib/tests/igt_stats.c
+++ b/lib/tests/igt_stats.c
@@ -23,10 +23,9 @@
  */
 
 #include "igt_core.h"
+#include "igt_macros.h"
 #include "igt_stats.h"
 
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
-
 static void push_fixture_1(igt_stats_t *stats)
 {
 	igt_stats_push(stats, 2);
diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
index b463f63c4..125dda7c5 100644
--- a/lib/xe/xe_oa_data_reader.c
+++ b/lib/xe/xe_oa_data_reader.c
@@ -15,12 +15,12 @@
 
 #include <xe_drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "xe_oa.h"
 #include "xe_oa_data_reader.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
index 310ddf1a2..dd5220aac 100644
--- a/tests/amdgpu/amd_mem.c
+++ b/tests/amdgpu/amd_mem.c
@@ -37,13 +37,11 @@
 #include <sys/prctl.h>
 #include <pthread.h>
 
+#include "igt_macros.h"
+
 #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
 #define DRM_GEM_MAP_SHIFT 20
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
-#endif
-
 static void test_mmap_large(amdgpu_device_handle dev);
 static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
 static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
index 9caf69f13..fcea58592 100644
--- a/tools/cnl_compute_wrpll.c
+++ b/tools/cnl_compute_wrpll.c
@@ -31,7 +31,7 @@
 #include <string.h>
 #include <math.h>
 
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
 {
diff --git a/tools/gputop.c b/tools/gputop.c
index fb1ee0fcf..6b3b95003 100644
--- a/tools/gputop.c
+++ b/tools/gputop.c
@@ -29,6 +29,7 @@
 #include "igt_core.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
+#include "igt_macros.h"
 #include "igt_profiling.h"
 
 enum utilization_type {
@@ -42,8 +43,6 @@ enum intel_driver_type {
 	INTEL_DRIVER_UNKNOWN,
 };
 
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
-
 static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
 
 #define ANSI_HEADER "\033[7m"
diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_perf_recorder.c
index 3f3692dc8..e8842c5b3 100644
--- a/tools/i915-perf/i915_perf_recorder.c
+++ b/tools/i915-perf/i915_perf_recorder.c
@@ -50,9 +50,9 @@
 #include "i915/perf_data.h"
 
 #include "i915_perf_recorder_commands.h"
+#include "igt_macros.h"
 
 #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #define MIN(a,b) ((a) < (b) ? (a) : (b))
 
diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 6155272eb..4b94de998 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -49,8 +49,7 @@
 #include "igt_perf.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 struct pmu_pair {
 	uint64_t cur;
diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
index af396a294..b8c6d9e99 100644
--- a/tools/intel_reg_spec.h
+++ b/tools/intel_reg_spec.h
@@ -24,6 +24,8 @@
 #ifndef __INTEL_REG_SPEC_H__
 #define __INTEL_REG_SPEC_H__
 
+#include "igt_macros.h"
+
 enum port_addr {
 	/* Negative port numbers are not real sideband ports. */
 	PORT_MMIO_32 = -127,
@@ -77,10 +79,6 @@ struct reg {
 	char *name;
 };
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
-#endif
-
 static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
 {
 	return realloc(ptr, nmemb * size);
diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
index 0e5965cf8..7b6913516 100644
--- a/tools/skl_compute_wrpll.c
+++ b/tools/skl_compute_wrpll.c
@@ -30,10 +30,10 @@
 #include <stdlib.h>
 #include <string.h>
 
+#include "igt_macros.h"
 #include "igt_stats.h"
 
 #define U64_MAX         ((uint64_t)~0ULL)
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
 
 #define WARN(cond, msg)	printf(msg)
 
diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
index ff4c0aaff..3fb308ca8 100644
--- a/tools/skl_ddb_allocation.c
+++ b/tools/skl_ddb_allocation.c
@@ -27,6 +27,8 @@
 #include <stddef.h>
 #include <string.h>
 
+#include "igt_macros.h"
+
 /**
  * container_of - cast a member of a structure out to the containing structure
  * @ptr:	the pointer to the member.
@@ -46,7 +48,6 @@
 
 #define I915_MAX_PIPES	3
 #define I915_MAX_PLANES	3
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 #define for_each_pipe(p) for ((p) = 0; (p) < 3; (p)++)
 #define for_each_plane(pipe, p) for ((p) = 0; (p) < 3; (p)++)
-- 
2.56.1

