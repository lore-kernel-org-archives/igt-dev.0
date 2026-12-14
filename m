Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8E3606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eip0hGNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B490310E51D;
	Mon, 14 Dec 2026 08:28:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D76910E110
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236842; x=1828772842;
 h=content-transfer-encoding:date:message-id:from:to:cc:
 subject:references:in-reply-to:mime-version;
 bh=1mdeRtRLNrnYuIenubGLnzDqGuS3yPo4SPO5lNdSiJU=;
 b=Eip0hGNk9pF3civ8lgqQKaR7oxQv9EbI1z6+VH7XJUc11x8tjFYkkbmI
 rNUVcE6jC/kfSlc2PV4at99TXaeGq+tstUg34tDviQTQMqrIdU69U7TRb
 jn8J3sWajVuGAPQVx5bT0gB3tnL8hM52G4dr5JmVXBCsM8i9thpDJUkQR
 EQ2YvbE0WOCCo/xN8pmRh03j6uM3a2J1xL8onLa60oVYghCS95DJU0Y4E
 w0KuRwdD3CGd18WAhliiriSa7+FRjyX8zmGjMSa5+939gAUKFulWTTf7e
 +KYBOdcr+q+NZ6hdDM2ZQ68xaekqokZTx9whc5y+8CJsZzM5bw9cpku0Q g==;
X-CSE-ConnectionGUID: YPNkpZ5LSxiiqpVAL3qgZQ==
X-CSE-MsgGUID: XKb49NF9RGmCFtH11DffdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6125839"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6125839"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:27:19 -0800
X-CSE-ConnectionGUID: +T9UNt0kTtyb/4oPXtg7Eg==
X-CSE-MsgGUID: AvTJVKPISzmi4dFBMdSPRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16663320"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:27:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 00:27:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 00:27:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 00:27:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kMVOruHB57zdzfUPc0zlUh63gXJ5JyiT3g5VB30Kzy65ivEeIV1DMsQaPj65+zXp1A701YWcqTJPwz2e/bX4OUMYIzf2ZxKNh3Ro8x0+9qA2k7GALhCjl6TDsFA4wJRI4Al3QST8jWLtfUOIydR0syK1nnwP89MBVfEJVr8YC505mfmgzDSUriwSzLpUMuNxTgaJk5C4HgJHFdymbYol2aVfWgHjFkz7IohoYAW6MRv9kJNeaFGopK9iSl0WT9cPXHoUB+dHRE24LSJ9PjlUkE2wCXORYnDo2IHHl4TaXSftcvsCj3PGRxlNt0otP/YHQew12+L+kFG4atCsxZmX5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1mdeRtRLNrnYuIenubGLnzDqGuS3yPo4SPO5lNdSiJU=;
 b=HjoPXFPIkBqaF5D5WoUm2QjT7uShJ5TuHb5vGEbSo1EdJrh0fswQr9wHnFLIze3JhQHUkM+EPigz7mXFPcy4vQGX2xzqFuZ1y0Pmqq/afTjNzlyEuy7CutZ8KvnASOx1unkUGk/j0RiqYbSXc9cw3simIIffprK5+cZLcWOsavI2cXuw4gqho2C8s+vTn0i5PmvmQMknukz9aL+9QoX9VtRyFm7i3aR7j4Hz7tEg20UmXvm29VyFXatdrbjohxBbtYzxfFstyckGNTySyx4zBfObThTGujaDxn2s5BdhNTNDEKC1aIcvjwJEMH02Un8xvAoECXrzhT40JSlOWKrtSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV3PR11MB8484.namprd11.prod.outlook.com (2603:10b6:408:1b4::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:27:15 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 08:27:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 09:27:33 +0100
Message-Id: <DNKBAK9T5ESG.3GCLKF6KX1LXT@intel.com>
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Krzysztof Niemiec <krzysztof.niemiec@intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v2 1/3] lib/igt_macros: Add dependency-free header
 and use it for ARRAY_SIZE
X-Mailer: aerc 0.22.1
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <53defe1f574bd44ef52230f24f01b6c21aa077c8.1796904868.git.sebastian.brzezinka@intel.com>
 <axxsM5rdBsM2saHZ@kniemiec-mobl1>
In-Reply-To: <axxsM5rdBsM2saHZ@kniemiec-mobl1>
X-ClientProxiedBy: WA2P291CA0015.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::28) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|LV3PR11MB8484:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a534b3b-9088-48d2-147f-08df59bc0ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261022115727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: gHsr785LecnH4gcR6DFobIwhiZ4Uoa1Oyln1bNIXO2o8O5Yv6HboM/iYyw0nGmAkKbLREHHQ0HMVhPzeqi6vQxubdjZ6ixSaecoRvxXW3zNl+9j/Y9utTlnu+6LaFrv31Z3N/R/csjYQrg1M+hNqNlJlwyPUYAItqCmlDOten5pPnQZOR/GAdfoOZ8gRRpaZXDqaSoUsHEhuLFbFHMhVwT3p9GnKLp/tFaLQAnsbYiQ7RDcMogqU/2ATMCdMz2VUwhDWswdNyelyaXZY72pwBZHbvXcDX7bf4J6d8ov9MSAOHOkVRXJUpja5FQaPNItYIJRmhu9QXh94xGZvMba9ktQ6qhtdgx52S9cdD+IwDIPbxHZSW2P9khOo+uPlOLAcPv+eJbMLquvH0j6VBbp23MEAy9bztugefWFun4j6ByhkFGsfnWGJ3Kb6Bl7x1DHlV3qX6VvEDiGdK0iNwCaR450Uqhzd6pSelc5uOlYswyFvTzU0eVw9BGp9dYUIfVBLEZPnnIVBnJeIPMmuGq6qMymTHz2fj392IqiSUqmwt3eH23PpZOkrTQf3bbZu0b49GKyoWWytNK4EuAxaJHMNUS53RFQZ7WBOUK8bYsVStfxLLNWSa12x559LZa0ELsvw7fy0KsCLV3fx6J1I1rUr0hxd39C3r6u5t9TVoHcqg88=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261022115727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0w4aThYQkNSZW5vZkNDZ3NKVTkwVkwyVkRwUlhSbDkrdGs5WEpTVTk3eHhO?=
 =?utf-8?B?T3BES2pHOGthaGlWcCtZd1pXeUVYd0RUVmRSTGUrVy9namlUK3ZuQmlINHpo?=
 =?utf-8?B?NmRXUmxoY2x6dTQrUWMrWWZ0MUk4bmw2OXh2Y3F6bTRTWmh5RGd1Z3c0OThy?=
 =?utf-8?B?d3ZsZTlLdHkwKzBNLzJoWGIvUFhHZ0lTNU9pamN0azdQK2hGOWxTSjM5dmpC?=
 =?utf-8?B?VVlPckxQOENCSC9QVVJLR3FLK2IyQVBJTlJNeXJIWEdmWUUra25jazlxelA5?=
 =?utf-8?B?WjNXL2NRRWV2UHg4Yy9DaWYyN2ladCtidVdQZ3crcW9LVGY5NXE0Z0VVTXE2?=
 =?utf-8?B?b2l1MHVpcHMya3dEc1h5WVppZ04zbjhKd3dVbWExLy9lTmdpRHJqdEVDamsy?=
 =?utf-8?B?Znk2dVZrbWlkb1VwQnBxck4rS0I4WG1OM3BsZlB2UHloZTBzZUs5T1VwYkNl?=
 =?utf-8?B?VUhTdTlBUWY0L3BsWTJjeGdFd2tWa0dyRWYwMDVqSWJMc05yV3prOTUrVkR3?=
 =?utf-8?B?TDIzZVQ4VUFPUUpiQVUrWllEbUt1WkhGMXdxSWtvc0NZQzl4ZmxMalFVYzRn?=
 =?utf-8?B?NER0cUFuWTllWW5QMHZHbmluV1ZnK2Uwb2h6aFEwK1Z3YVZKdEMyM21qVGdP?=
 =?utf-8?B?WGxFbmY0RU5yYWhwb1FTU3ZhMUFRM3hDNFNOL2dOcjBHSXV6d2dHUmNnVFgw?=
 =?utf-8?B?TjhTcGZIcHlFS25Cb0t6eDhmNzBybGFBU0xxcFhZbURpZFlZeWNWdHdDUmlD?=
 =?utf-8?B?SmN2emxxd0F4K2MxQlMxREgvVUpRM3FuSTVHRGYzdWRzVXFMMkw3WVY5Y3JS?=
 =?utf-8?B?NktnYjM5Rk9qbjlJZThPN0V5bXVyN0lrQ0FVZHNFcXRHenhDWWdhUWgyaFVq?=
 =?utf-8?B?K205VGtnQnFsbXpPa3c0V2hERFBKTVhzck9IYW03cEx6ZC92QVJCaHBDVlVG?=
 =?utf-8?B?UHhRb0NlM1FRbFU0TU5uelJwOUdtUENGenhmd212TkdVK1BGQnQ5cEZuM0xn?=
 =?utf-8?B?MkRKdUpabEpKM2tpdS9LUFZ3ZXZrS3NqUkQzVmwxSExmUnV6ektrbDY3ckI1?=
 =?utf-8?B?ZFNWTnFnNWJGZDVQL1hQSldyQ1JXOE01R3ZWZWxyS1RYZFJCU0NWMWkzY3E4?=
 =?utf-8?B?ZFlXdXc1UlZLMGJ5SVJDOFlXU042WGV6SmtyWUYvSVBxK1ZWUnZBaytkWTM2?=
 =?utf-8?B?VHRITHZDUUJRSWN4WWwvT2VDNEZ3RklOWXpWMVBYY01odkJMMDA5SlZtcnBw?=
 =?utf-8?B?NjZrRjhaQVp4dnNIcGdHd0FaRExDZXBRODJyNHh3ZTB3ZGJtQm1Cd0hLa1pB?=
 =?utf-8?B?eU5KWGZkUWhJL1plS0RCRUtnZ1BYZTc1bDVPM1hMQ3Y0WVViQ3VFSlR0ME1S?=
 =?utf-8?B?d1pIUy9hKy9jcEpWUndoSWxTckpXdHBjN2diUmU0WTdoMmVIVEV5Z0VyQmxB?=
 =?utf-8?B?VnNybmgwU3Y3ZkliTktmYUxpbXEweHhSbm85SFRTdVRlaWVqcnF5YW95WEVR?=
 =?utf-8?B?ZlBqY3BoQmk1WldsUFMrdlJGdkE5WUsrUFlCaFRiVnJnVWZwUkRSUTdJTEgz?=
 =?utf-8?B?ZmFSRERvdUlsK0JJUFNaelRmQ1hCa1N6NzVTak5kZW9CT25IeVZHMm1pKzlK?=
 =?utf-8?B?Q1VwVEh2M3RWcWFEbFUxN2c5RXdJaXF1RUFib3UzdTIxelpXNVVyM3FyY28v?=
 =?utf-8?B?d01qYUV1bmp0cHN2MTRhS0xDZlJlQWxjc2d2bkR6cDZVTktyTjQwRmxCYitw?=
 =?utf-8?B?aENydldrZWRSY1JUR1U4QjFWY2FSS0JrTFM0WU5sZjVUd1BnREd6V0J5QXd1?=
 =?utf-8?B?ZnEwcWk2aVphWDJRd2VXUmxON3NHUXZvaFpwdElNa2hkYXY4cGgyMk5yNUxB?=
 =?utf-8?B?amp0MzJXbDVWaVFPci9sTVZLS2s3ck01RXJHeFlBMEg2TWMvZHoxS09ka3M0?=
 =?utf-8?B?VVY2Qm1xNnlVWUJQcGUrV3dRdUF3bWZJQnExemJWS3BRWHFEWThRU3Z5QUti?=
 =?utf-8?B?Wnh4MmgvdU1LYXhZK014V29qeUtwb2h4eFhIZmEyVkpVelFhSTRBNFJ5U01j?=
 =?utf-8?B?T0hQYzJNNDRyeDAzUXBLRWE3MVluNHh6R0dWNnhXZVdIWFpxUjdQSTFNOSt3?=
 =?utf-8?B?OWY3WUpHNlQ2YjNETnEyV3ozNjZiNVM3VmdLbXQxdjFMcFcxRGorbkRIYko1?=
 =?utf-8?B?T05RMXAxVUZFRUJWRDEvODVrU2JHZ0w4ejZZaUpNN2ZyUEhzOUJSQUxBVlFZ?=
 =?utf-8?B?VkxZVHo3d0QxNkNETHhJRFBzNWxYNGE3NGZxS0xlcWhDT0pmT0NnNmNZK0pi?=
 =?utf-8?B?Z21iaHRLbldaYXBDTFVkNC9FUGtIcTNLczA4TUxSV1EzVGhlUTdrL2lCdWJY?=
 =?utf-8?Q?vmxV3aGibOUZ9Zw4=3D?=
X-Exchange-RoutingPolicyChecked: obcSV0oOzb6NxMNtCz27AWt118ej0WSDYAENNRw7uLqtwh5hMH+4s8j4aQwp/iXpdsEoKyjXiMh2tR3PGkYC8opbLYsf8lImEPLZo8ylIQS7PmQDxGe3QM1U21sDiwfcnS0ykuqKO7lLkFT1KextJrqifNMgcKyGD2aDcBfpxZC9do2eS0pKD/rQ1XHzJ/Rxizuu85wCpkuWsVAtt+Ww6bDCTtQoBhaVFzi9dbD/fzVZLo/8Z8k6xrKgM3uuubJZFV4ddMBS7JnTGIy/OEKUdRy8RS7DbL/aiVjlCyvxPihJicsZTS02uH7BeRmzfhefT+5MLWCdK/9YryjaRlGK2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a534b3b-9088-48d2-147f-08df59bc0ed1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:27:14.8297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y5W40UYUK9VuNzfwHdteBZht6i6swvFC1quXwq0+9kFFuskX0tS0m35hXZArI0J4AvItAQHFobbJ7Re2JyYxBWVacK1KN5rR7pRsDysIXKw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8484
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri Dec 11, 2026 at 10:56 PM CET, Krzysztof Niemiec wrote:
> Hi Sebastian,
>
> On 2026-12-10 at 13:19:05 +0100, Sebastian Brzezinka wrote:
>> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h=
.
>> Tools and small library objects that only need the macro have worked
>> around this by defining their own copy.
>>=20
>> Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
>> ARRAY_SIZE() there.
>>=20
>
> Probably out of scope of this patch, and this should IMO go in regardless
> to get the separate file started; but I imagine you can put more macros
> in igt_macros.h? for example ALIGN() from lib/drmtest.h seems generic
> enough; tools/null_state_gen/intel_batchbuffer.h defines its own ALIGN()
> doing the same thing. tools/intel_watermark.c (to list an example random
> file in tools) has a MASK() thats just bit shifts; there's 9 (almost)
> identical definitions of MAX() in the codebase, 7 distinct MIN()s, etc.
> I think it's worth a follow up series to put all of the very generic
> macros in igt_macros.h, especially since there's (seemingly) not that
> many of them and it's not much more costly linker wise to do that.
I'll handle that in a followup this series already has plenty of
small changes.

>
> Otherwise LGTM.
>
> Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
>
> Thanks
> Krzysztof
>
>> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Thanks.

--=20
Best regards,
Sebastian

