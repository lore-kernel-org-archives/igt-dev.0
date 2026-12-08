Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0A7606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDx4QMNb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6653110E230;
	Tue,  8 Dec 2026 11:15:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95BCA10F9A9;
 Tue,  8 Dec 2026 11:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796728486; x=1828264486;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=lFS6H52VQlQYSGElhXLMwt+ldQXsT5GiHA96q1NTf1E=;
 b=iDx4QMNbjZCmEwQKQKKfplXsoZ/6dmQaaSVvSeIjZ6NgrOPf6TkmW8Z8
 AssKOMmooszaA99UcK5rt7WbJHRTmKnWqH7hExbruh5Q5h1rPH2IJIUVm
 1L5+VHpHCWlr1773XDMYV8vslueedPzaazifO9/M2NABa6WIFq0e9eHlK
 lnDHYu578Fvxj9isyIQdD93M1QkUl2SqaFr1mwbN0lWDITze0PmWsomrY
 otAnziGZiWDNMuS9UZXHGqp/cYW4UlHxry9byacasyVw5F8hcQO4N4wZC
 TQDuE/x7oLaFOYlw4kl4Q2b7JWGkZqFvi15SasWzXpQwx3nCUXuZWxrPl w==;
X-CSE-ConnectionGUID: mKE8M3uhSL+0Aoni2DltjQ==
X-CSE-MsgGUID: vLOw+RWQQIaNs+vhjROV0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="62476"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="62476"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:14:46 -0800
X-CSE-ConnectionGUID: z/8bF02JT/i7Ou2lShZGOQ==
X-CSE-MsgGUID: 4z5LH6Q9Rju8LMaQO8FdDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16916557"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:14:46 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:14:45 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:14:45 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.1) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:14:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LMDm5lb5RFV6JWvq3gfzHShJHgRxUlTSXdVCmdZ1mZU2HtYXGQ+ng0Zx6tvZ+4UcD7Kkvo9vRPh5hrTxcHotF0/TqlxIlPGz5Jr+mY+hefsMVbbnqDTQGP0AWVbqjHdspLJWNBMWPpUPkMr+CaU9zndC8LKQf1IrphX6SJiPOFlk7rSWc2EixxXEIEfLu9Lv2k0SZWnIstEffKqD5iGcVrT2p+yntx/7p2RIuGj4YN237CXXce6Yj9PfpdRqQ2cZCN57eoORyHn9uiZQPy/8aJ9y0109ToUqcT9/R+7QpEg1DWyXtzDK5Smy3HfASY1CCt7ZVbx3dUPl/IAmhnSwAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=74i+XXwD4s1jjY4deT5mt1hrmpPU59Cic4mfavAeZWY=;
 b=NmMGyJjX53QxTGJ9Zxkg1MuPMpdDLUgzSyM71KfNHtNkOMQmgkuncNnhNZ2gDY3RFcw0NVGma/zN6qGU4EQ2LaO1L3s2AztfMIS6/ZLH6QIien0GT3Aoo6GkXbvb+AXvQvSWWr243L65ghTq9WoICswh4YmaYp3KjKTnUaOK80rmTdG9U3MlgNJamdjSG49uH5Q4DNoX8zIlzUVa7V+dtYqZy8qnu+SzTC+QsE5mwEo9WDXY7XOVd+zRSY7egif9OmgQngt70egXd5OXuNW+p2SrHl1KQNveusxROAsVloeC2qvyLPjgYYG1COcpQbQC3bnbE6RvprlzR35oXeEGwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by LV2PR11MB108990.namprd11.prod.outlook.com (2603:10b6:408:413::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:14:39 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:14:38 +0000
Message-ID: <a5dffcf0-4307-47f3-8fcb-110d75848a22@intel.com>
Date: Tue, 8 Dec 2026 12:14:34 +0100
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tests/intel?=
 =?UTF-8?Q?/xe=5Fexec=5Fsip=3A_introduce_out-of-band_exception_tests?=
To: <igt-dev@lists.freedesktop.org>, <I915-ci-infra@lists.freedesktop.org>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <179672447237.2653.3756553411069761733@cb49ba711c45>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <179672447237.2653.3756553411069761733@cb49ba711c45>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI4PEPF000001D0.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::852) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|LV2PR11MB108990:EE_
X-MS-Office365-Filtering-Correlation-Id: 31cd10da-2654-4ee2-cca4-08df551c72f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026130827099003|261026135527099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261021133027099003|261021130227099003|261021135927099003|261022115727099003|261022113327099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: nh9k0afaCX8au7VpCoX00OYogv7thIVQGJO0wJKepHg4EUPRtwDb/eaRnb6kQgFrrPf6nEhmEjKocBwmOXxHYqJ2aAgHuLOvSCArQw7vsSrVS8+pgRjiJw72fqGrrGpktx6Y9XxVU4B6rEvYingzcRopO26ERIzANoZ/240GVLz9rnR6/zJMGvdBLAJTu88jkDI2L++Yp1y2jjJ9hhwQfMXioa8MYLAwgpLcPcfMhO0JcjuhT7zV70QkX8Jq912h3Y+YojBNCLZg+rLOYoxlEqvT0Aj3t3OOV4wkOcQeiUmfny8S5jaZSuKVbYUbWCX0qd32HT7mVy+RrZGgueoSh2vfResBPn2KmilZDAyQObbhWufUqKGSfu8Zbz4JotvGlMSP438WOtkxvO2x9bCZYjkq/eK06BWKvuzj+u88xFNIQgyRg+6NXegEWyIuS1fInxPN/zmqA12orVxRMqAHhRnZyFitourejZFqRpyrvvka+1qodH1BsojvwW0CjG/SKtayHleemRSk0M79iwdvWH16ML6ZpaxDuLBrpHvcVjaAsGsB6zDGM2SO+0y5jup85xo5MGdBhcJ4ctF5r/vj5Y5IxBlzgjUSRWG7xWJLtxk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026130827099003)(261026135527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021133027099003)(261021130227099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGg4THA3NHZyaURVVTRrNVVYTVFmVDZOVmk1amprYmpGbUlHRXlqZkphK09z?=
 =?utf-8?B?WUhac29RdmYycVRnT2NEZVMzMEN0RjNlRkY4d2FoT0g5UzRYb2JDTlVTSk1F?=
 =?utf-8?B?cmxKZ3R6QzcyQjRDb3Bpd1dsNHUzWXFxODVqbnBSTTlMWUxxa0k0NDZueTJv?=
 =?utf-8?B?Q0V6NGprTWI0ZkdERnVwZk1USmtJRjVMMC92Zi92Qm0yZE1TN3lSdktVVStp?=
 =?utf-8?B?K1hLYVhSbG80YnA5VklpK3phb3B2eFRDcVlEV2QyTkhkc0dVbnZXR2ZITHhm?=
 =?utf-8?B?a3piWXM2R2xPdUppQWJWWWhJcFZjRk5LM2xMakV4ZEhSTkcvckcwZG5UMFE5?=
 =?utf-8?B?blhpK2hZYThGUmwxbEdlNDVFNGFKeXFaYmdRT0RDRkN4L2NrazNlYVBsdEpC?=
 =?utf-8?B?VE8yT2dYTUx1aUZkckg4VGFMbURDbGo2TzREeFQxRGlmWGEvemdoZTIyTDdZ?=
 =?utf-8?B?anIzVEZTRlJ0WmNhbXRSSlZ4TjFBRGhkVlNWaEhQK09vT2FGSFdmT3pPQ3dG?=
 =?utf-8?B?K1VRMFdLUGpyU1VRQ1craGQ5S0RNSGdKaERvbXk2U21LK01GeWJhUkVxWFkw?=
 =?utf-8?B?U2pMcXZUbzVtZzdjNmM2RWhiTjFxb1VxSkFac2RxQkZrakhDV0FzVS9OWTBD?=
 =?utf-8?B?ZmRxTjRGY3pJdjlINE1YN21jMFl0WlVSZVdOMGluWlVreGl2aU5yMUlmRUVl?=
 =?utf-8?B?TXhPU0gydUloUFpRQXR2MStLbFc5QzdjeUh5OVg1RU9QTld1K1FaWEgrd2RT?=
 =?utf-8?B?NGVtejhyTWhiQVRyVGJ2d25ydmV4akF0K05IZ0JGMkFPMmVNejZjZkF1Q1dh?=
 =?utf-8?B?bjVmVHZONW80WUpCWlJNaktBNVVFZmFsUzVzNWd6aHcyemQraTJEZTg4bG9J?=
 =?utf-8?B?YTVtRGIzeXorQlNjOVcwckRhc2NLZ0haWGhqRDk2bFhtTVYvaGhRejlkOUFE?=
 =?utf-8?B?ejBocWV3YXdFaUJIQWtnelVKWUozOVpMMW1LUmNBMDMxYk03UlFSYW1yM0JU?=
 =?utf-8?B?WHlQOFBGMEs4MDE1ZWFkSVpxa2taZlBxVFI5WTZTV1JMeGpqeDZqWS9mUytV?=
 =?utf-8?B?dGc2TWhKcnN5bnl0cFpMaVVpVjAxMS9rWkY5UG9uMXA4MnM1ZGY2Q3c3YXlR?=
 =?utf-8?B?RUtOM0FMeVZaUExRRWlpQUxvT1d4Nnp1UlVCT0l5ZHJpekMzUXVwekVjWUNo?=
 =?utf-8?B?YnlFQ1JINlVOdTJPMi9leHpxcTVaWmlIYXRVSkpNRi81YXY4SjRBZmJsdWtj?=
 =?utf-8?B?NmNxeGlqUnBsN3NidHRuT2xVS2xaVUFBYS81amVaNmU5dlFDQjJ2RDljRk91?=
 =?utf-8?B?WGo2SUhVaGhJNTUyaVlJY3czTFNVNTBYdGNOSFNvWGpRUCtsVHF0Y1NKMEhM?=
 =?utf-8?B?bjhBUkZYWW1xWmozV3R3OXlJendtdUlMRk5rTHQvMkFJZjZwVEhDM1hvalFq?=
 =?utf-8?B?TlBGVE42c1RYUWpzR1dDdHBPTGlKVWdzeWhwQ2Q1MVl3clR6L1VxTndDeE5v?=
 =?utf-8?B?WS9xL0dSTGloUUF6bTlXWUdpSk9KNnd3dktWTThSMjNzM2h0OExiRUE0ZDlF?=
 =?utf-8?B?dVo5REN3UHh3SWlPR0psbXBqZGpobU1hR3dNWHh6WkdIWTFqRjMyOWZkdWs3?=
 =?utf-8?B?U3RaZit6UmVaN2ROQVMybWNVWmhtVHJnM1V3UmhmcDFCeUEycGVmT0tYK2ds?=
 =?utf-8?B?KzdnTGhTeklQZHF1MlpUTS90Nld1Z2hIZUsyTi9lK0VmNWRJbEhTaFY1Y2xa?=
 =?utf-8?B?bzBBNEhSNm4rNHZuRTZLdjdCVTRJSjhNMnBHaW04Z2t2SGE5NkRWVjA1UWQ2?=
 =?utf-8?B?cWZzVUlROTh0THB0UlRUaXc4M2pJcXdjWlpTTEo4b2tsNzFRU1B1QnJ4ekRM?=
 =?utf-8?B?U08ybVhBKzVYVmtFdnZnM05DZ3hVNEo2RElVYmZSUElYa29TQkVTV2tiQ2lG?=
 =?utf-8?B?RWtnczJCVXNYRkh0OXlSOXNXWU1OS1dudG0zSW50Y3dtU0tnbnVUTFpuQ0F5?=
 =?utf-8?B?c2toa01QaG1LY04wbWZzOVdBNWNVcWZVMVdTMFR4QjlqSFVNZTJ4YWl0NmdZ?=
 =?utf-8?B?MnkvL2R6QllMNnJSekp0OEJsWUxvcWJ1RklkekNENmx2NG1WZkZEYldrOHJ6?=
 =?utf-8?B?ckdVNitZVlM5a2l1V0RHNTYzemRWVU1FUVZnZmJKRTZvS3ZLU3ZWRHVTaEJx?=
 =?utf-8?B?Z2svbUNpaVlBR1I1cUROUUhKbnFDNzZtZDZjNG4zTFdzN1dVOUV3NDQ2Y3dy?=
 =?utf-8?B?MVZEQWNLSHlYdEJMU1JVLzhETE1yNUNqNkVvU3JpQ2NVWDhRay9USGhlWFBM?=
 =?utf-8?B?cCtxYmxvc3V3VGJHMkE0NGxlMHdsUjE0c1N1S3ZBT0QxajdyVXpqZz09?=
X-Exchange-RoutingPolicyChecked: aq4rtg56SNoz0kzzYpQAtfLTCCe09nCv/GzDwH++GItxgDU8OpVDoXU5CLgVOmlWOZK7KiO5Lk/3pcG/wZHZ3Mqr8kpI+wzgnZ5sW5uAKR1xg7Z5/rvatftEjGL8TYQWbo71B6ZvbAywnpWUIqiSjU8wVZIDjeOFXSqcDahYFsu0sw0VivT0jzbDJnl2judiSeEvFeSIduCHk5rDzW+ub2cCuVxtvD1a7BfKXlLQxohAdWXYUVI12ou5psOdD3O7qHM0rFCQg8jB7oANr1y1ID6kSByZTSzoLCRPqwTDPKtrfgX/ueobaaL9ZOv47pw+IurSPiNopCMYY6ogeRz8+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 31cd10da-2654-4ee2-cca4-08df551c72f8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:14:38.7361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rvSfEjzKxlhMDAL9FzzNpMqsq6ZjGceM3D/SJudrwnQccOhtx+SRwlKBZRagGBRIHpjHIbIPbhnmKLaF0QqmSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB108990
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


W dniu 8.12.2026 o 11:07, Patchwork pisze:
> Project List - Patchwork *Patch Details*
> *Series:* 	tests/intel/xe_exec_sip: introduce out-of-band exception tests
> *URL:* 	https://patchwork.freedesktop.org/series/180728/
> *State:* 	failure
> *Details:* 
> https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/index.html
>
>
>   CI Bug Log - changes from XEIGT_9229_FULL -> XEIGTPW_16277_FULL
>
>
>     Summary
>
> *FAILURE*
>
> Serious unknown changes coming with XEIGTPW_16277_FULL absolutely need 
> to be
> verified manually.
>
> If you think the reported changes have nothing to do with the changes
> introduced in XEIGTPW_16277_FULL, please notify your bug team 
> (I915-ci-infra@lists.freedesktop.org) to allow them
> to document this new failure mode, which will reduce false positives 
> in CI.
>
>
>     Participating hosts (3 -> 3)
>
> No changes in participating hosts
>
>
>     Possible new issues
>
> Here are the unknown changes that may have been introduced in 
> XEIGTPW_16277_FULL:
>
>
>       IGT changes
>
>
>         Possible regressions
>
>  *
>
>     igt@kms_lease@master-vs-lease:
>
>       o shard-bmg: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9229/shard-bmg-6/igt@kms_lease@master-vs-lease.html>
>         -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-8/igt@kms_lease@master-vs-lease.html>
>         +2 other tests abort
>  *
>
>     igt@xe_exec_sip@oob-exception-disabled-nosip@drm_xe_engine_class_render0:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-7/igt@xe_exec_sip@oob-exception-disabled-nosip@drm_xe_engine_class_render0.html>
>         +2 other tests skip
>  *
>
>     igt@xe_exec_sip@oob-exception-mode-enabled-sip@drm_xe_engine_class_compute0:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-lnl-7/igt@xe_exec_sip@oob-exception-mode-enabled-sip@drm_xe_engine_class_compute0.html>
>         +14 other tests skip
>  *
>
>     igt@xe_exec_sip@oob-exception-mode-enabled-sip@drm_xe_engine_class_render0:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-ptl-6/igt@xe_exec_sip@oob-exception-mode-enabled-sip@drm_xe_engine_class_render0.html>
>         +4 other tests skip
>

Expected OOB skips.

Other failures are not related.


Regards

Andrzej


>  *
>
>  *
>
>     igt@xe_exec_threads@threads-hang-fd-userptr-rebind:
>
>       o shard-bmg: NOTRUN -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-4/igt@xe_exec_threads@threads-hang-fd-userptr-rebind.html>
>         +6 other tests abort
>  *
>
>     igt@xe_pm@s4-multiple-execs:
>
>       o shard-lnl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9229/shard-lnl-4/igt@xe_pm@s4-multiple-execs.html>
>         -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-lnl-7/igt@xe_pm@s4-multiple-execs.html>
>
>
>         Warnings
>
>  *
>
>     igt@kms_bw@linear-tiling-4-displays-target-3840x2160p:
>
>       o shard-bmg: SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9229/shard-bmg-10/igt@kms_bw@linear-tiling-4-displays-target-3840x2160p.html>
>         (Intel XE#367
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/367>) ->
>         ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-10/igt@kms_bw@linear-tiling-4-displays-target-3840x2160p.html>
>  *
>
>     igt@xe_fault_injection@inject-fault-probe-function-xe_mmio_probe_early:
>
>       o shard-bmg: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9229/shard-bmg-4/igt@xe_fault_injection@inject-fault-probe-function-xe_mmio_probe_early.html>
>         (Intel XE#9928
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9928>) ->
>         ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-3/igt@xe_fault_injection@inject-fault-probe-function-xe_mmio_probe_early.html>
>  *
>
>     igt@xe_sriov_scheduling@equal-throughput-normal-priority@numvfs-random-gt0-rcs0:
>
>       o shard-bmg: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9229/shard-bmg-1/igt@xe_sriov_scheduling@equal-throughput-normal-priority@numvfs-random-gt0-rcs0.html>
>         (Intel XE#9927
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9927>) ->
>         ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16277/shard-bmg-9/igt@xe_sriov_scheduling@equal-throughput-normal-priority@numvfs-random-gt0-rcs0.html>
>         +1 other test abort
>
>
