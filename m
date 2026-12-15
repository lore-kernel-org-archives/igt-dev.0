Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1DE606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCQFd19j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DB7410E136;
	Tue, 15 Dec 2026 11:03:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5F8810E136
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332553; x=1828868553;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AZ9zUoVFF3/V+wJz68gWJpNfDjSU3Xtd5/zvx+D5Lbc=;
 b=MCQFd19jSG2tC2ok9U+hZc4dYlImmiS6NX1KJ16hq7IA2rPClAIWlizb
 eBT5dDhVfhYGpqXctGfssS3nfbogQEmZRTCqNzr++hHirN5KGY/tzrTBu
 w2yosPU0UsQtaCSf3Vc397soBLChZjEchUXqMsJEU0pX1N1Y/Y+20z2eW
 QPoXAIn+mbbpkpIwJ2PoVkv4WnV7nZyCwK4aUwlIIer8xUdzjGR+GgIIw
 7HZ6akloPdRIS27cd33Q/7VBASSWJIPDoy+JUcr5q8n6egCYyND7T7Tp6
 YAZULFtJebttTwTY/SIyyEX4/CHqkhPMafsgHca9pJpLdREshyuJo1NFk Q==;
X-CSE-ConnectionGUID: rXTmKa1JTtGLqXOpPYrCcQ==
X-CSE-MsgGUID: hGCeCNSLS+a+1vgXoMzUbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6255381"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6255381"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:02:32 -0800
X-CSE-ConnectionGUID: l1NYvEN8RgOcHjSp8L6hyg==
X-CSE-MsgGUID: R4KgZsMYTiK2aJl2jlOHDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17144969"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:02:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:02:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 03:02:31 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.46) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:02:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZM3i+JPODZiGys0sDL3mu90v8dZIj4K+6y+PSsP5Oox14DT4Xrz4LafX9wCbS4IJgs8WSqyZX9ffMYEnopHYCBG3Zbms59SmG/YE6woAx0CnDO68pDSKIHDeUZkkeezSWsTFItusffMZs7aki5WSmPXDmGGRnRcOIq9wF92qNtAAyCXwCafCrxZzzYkLhogWHG2em25bKU63jIotb85yslwYP+xUXPmKURmbqpOwyppYvB+bXD1fDO1LVmct9ChycK7uGeJTPqB7xlO/CqwRaEt+pgV7mRgs+lglFagOPPtkSvHogkdA2vLYF4dul6UAoKdx32I3XwCWG2BiILhlDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AZ9zUoVFF3/V+wJz68gWJpNfDjSU3Xtd5/zvx+D5Lbc=;
 b=DkL0zz53u5G1mh4sCjIylvgGgxOvo+PfbAmuQ/GXr1hAabkVmcOiEYU3LxuFiKRr4NNKqQQWCZTFLXem4wWizkEZ8PBYk7CNgs4rzH+IqM1mXObIgbvoI78k00/ov49KRg/mTQa0KSD5kV0JIgeuLRyoX3vG0YUJzqUd8eTpR+BU6SITZYGzW1vzxLyMjd0/reieyjjLeRl+YCeXZxh3Ldj6ZVM307kKQGuvshp1Gbw5u1d97GYvGP+S1yivIiQg7hS+jPY0W9ndhvlPRVa27+euZhLPLXshfD/qRhp8XjxluuozA1QmEVWx1KFSmhp6B6F1hjTYFR7j3o7wX5z+6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by DS3PR11MB9868.namprd11.prod.outlook.com (2603:10b6:8:366::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:02:29 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:02:29 +0000
Message-ID: <2f1f09a2-961e-4fd2-a4ad-17481e9b5c22@intel.com>
Date: Tue, 15 Dec 2026 12:02:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/16] lib/iga64_macros: use stateless A64 addressing for
 xe-xe3 sends
To: =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Dominik Karol Piatkowski
 <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-7-93a5a8f34274@intel.com>
 <bi7gxupvuppaxboa6zkzczuzjz7fk5op24kajitlygjrpzmeyi@cb3xb7ntywgf>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <bi7gxupvuppaxboa6zkzczuzjz7fk5op24kajitlygjrpzmeyi@cb3xb7ntywgf>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0066.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35a::8) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|DS3PR11MB9868:EE_
X-MS-Office365-Filtering-Correlation-Id: a9d6b5be-1842-440b-2c68-08df5a9ae940
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261009221727099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: gO/hJ0WSuVl2OBzysan9qSKip8MCeg2+8Zep0ymMtjQnxpRt/tvnoCWdNpcWhfC3pGdHf5I0BZ9pWOI2XbXUok8py/eHJWM/h+kMw9+DBArEDOiWyLMGFAmMaUfnD4WbZVgdLdec07Q2C/RE3AjRfcrhLiC9uxwmUmc4KvwsjRPqxmHc5Do1g426/s8gix184FDEb0xuMZogKdAm5YHcAvipeUURl03442Z/UBq6Cix35/CphXIONlJ1yv4cABFCg7uEtZLHZ4KnGDXHrba0qkS3gjb8S/5sljI0/Gp0VhlPZ814xIYuljpD/9bPUopze7/5wFTz4t4S7dq1sqCKPo9M7jw5JfrEeMB/rKXjhs+z6PZvbPGz3BJIslthhRPfzSNxGJjQngITgt1lL/JQY2l+4gJKdl6jJ0J2Ua4ntEZsGRo6MveWebZFQp2XpT77sA91eN7WLRKt7lEt2La1M6sjCGdb052scta/fVLF/ORPdsr+WVVdRudohuD29BJncwc1KTLoQf5dwslAjV6aUsi7j3pT/BmBJNl+uT58zx/MlLCoN18EQ1+dx1ZNsVW9TqRG9qD61mkunwcDjz62cXBY19aPd7pI2PC1Rz/VHFC8cwg0lMPYGObubEH0ELDg5QnUJ8PLLk5/W87DNklkmbAHdWCbVQ42zX6euMQZPlM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2lwK20wNU9DZTBoeWRNQmJWdjlHUm9yQVNnWWdja3BwYlJhUnVVMndGYVox?=
 =?utf-8?B?SW5XbVZFWW5nS0t4YzJwOTB4K1orUFI3d1ZnSkdSQjBiQWIzSWxHbFIwendO?=
 =?utf-8?B?QTVUTUxsZ25JYmluRzdsWE1lQ3kvelFjb2JzWmRjYjNVaDJqUzlKTmdzdlV3?=
 =?utf-8?B?dVNydUNvUU5QQ29GUTI0UUMwT0lldHNxZWNOMElTNkJvdVJrbUtCdC94aG5G?=
 =?utf-8?B?bitUdG1yeU5ncTJZZkVIbU9GM05VcFJNMi9kdllPTGRsNUNTY2JLVUowWFZn?=
 =?utf-8?B?STU2RmZHdm41NlBtSFBKdTBtQTJyejhuUlcxK3ZjZFRQWlRJUFhBWjJtYlI2?=
 =?utf-8?B?Sm54emI2K2VneXQ0djhsZE5jN1BKNVF1RXJJZTY0S1pGd202SjhhYmw4MHc3?=
 =?utf-8?B?VS9xMFphMVAybUhXaUIrMG5EYVFFT2VGZUN6SXJqTG84d1U2SlpmR1N3M25v?=
 =?utf-8?B?Q0hCZGVRekhNQTJaUVJWZDJCZGh0U2tsZWlhb0F3cGQxZW5qMzBrSlpZODhN?=
 =?utf-8?B?dmdpWUVrUHM0VTgyL3ZtNzRocFc5MHYvMGk3T2I1eWNwSHMyZEE2Vm41cFcr?=
 =?utf-8?B?ZUNGbzRVNUI5engwaTlGYys1ZUtUc2FJdnhYb0xYd2U2cnZRKzNXdjRPSGVG?=
 =?utf-8?B?Sng4c0FhcVl4QlQ2bW1XMVJ6NEo5K0o3S1JSNHFXQUJDdjRVUzREWnM4QVZJ?=
 =?utf-8?B?SjM1T0thSE92K3YxTWVGYUkrbE1hUDlzbHpCbk5yaFJDTGNYL1ArN3VpdkFI?=
 =?utf-8?B?a3cySElIdzBKN3FxbFA1S2MxZ1pCRFBnbDZtanNSZ2hzT0thZ3YzaVREUnpC?=
 =?utf-8?B?Rlk4cHpMYVZQeUVUb2hJSkxQVmdCTHBqQ01XWThwS20zVGJLZnpmbEo2K3pw?=
 =?utf-8?B?QjFlTVFETDhwZ051Z1R0MCs5QWpLenJFSExhU3l3MEdIWkpPUzZ1bFIxNUZ1?=
 =?utf-8?B?RlI5RXdQSU14VHpwTG9yamxQZzRUQTM4dkxTR09PWEZJcVo4cVBCbDJaa0xs?=
 =?utf-8?B?eFJ3QnNVK2JqQkNRNU5SZnRlK2hrZitodXpOVThhWGZlNnR0YjkxSmVtMWRU?=
 =?utf-8?B?ellmTUYwQnBEZkFFYk5Pc1FYSkxZTFluamxLOU5GL0NTdWJoK05NY2NLbWRt?=
 =?utf-8?B?VnZCMWNrYlBYNzZnbWNiUTJyVHV1TmxXRzV0YXJycXMzbXp2UGIxTmVZa1V3?=
 =?utf-8?B?QnQwYzhyUkNZeHNYTGc0eERGNHdsYk01UjcwdmlFUWpaTDNCMC9HY3JRR1F2?=
 =?utf-8?B?WVBFRVcwaDdTcy9HOHQ1clRja1pGamxyM2ZjMFRTc0sxcmwrVHpadEhiN1NX?=
 =?utf-8?B?SFJNWTlKQU5SbXZveTZvZGUrOHd0dTJyZ0VIdmozTXEyZ01yZGpmSG9HeG9v?=
 =?utf-8?B?RVptU0hvZE9QVFE0VUZBbCs0VFdxQUc0bTZ3VmxxODJoQy9GTVdjWGVRYWY0?=
 =?utf-8?B?TEptMEYwT09DVW1VZGZXZkJxVGkyQXQ0NGk1U2gwMjVPd2R2cFJHREIrdGda?=
 =?utf-8?B?V0NSaTVkTGkvd0ZHUEdTQmRYNEZIYUhOUjhhOW13MDVGZTJPZFk3N1NNbFdZ?=
 =?utf-8?B?TkNvWVF1b2ZtYzNOUjJuSUtKYjJWSDRTU1NLZm50TlFIa2VRbnJpMzJtekxi?=
 =?utf-8?B?Zm1NQ1o0UzN3NjIzOENXNnQ3ajhRUGJ4RHdWMUFjNUhPRzRuRUt4SGlPRDI0?=
 =?utf-8?B?RVJDTng3Nm1ib2JGakNKSC9lWUVkVTBnb29VUmF0dmVkSEpyTjFGUkQxdkVY?=
 =?utf-8?B?MkUwMm4xNGtnc3V4TzZxOXNZdUJONDdJeVhPOHlEMEYwNmcxbmNGOFYxUDl4?=
 =?utf-8?B?ZEx1MFNRWm1Td1NwMGtxZjhwc29YL0dCbzlUMU4rNitRTDF2dlFFandwRVhJ?=
 =?utf-8?B?cnNvUllLbnpEVjFFa3ZoRnNBVldwT04vWHowYitqbG5Lblo3WWJWRkhrbEVY?=
 =?utf-8?B?Mzh6a2J5NmhvZm5YZ0Z4TTduTnFPNktCNnNRSTZJbnVGRjRMeTFlazlNTnho?=
 =?utf-8?B?QUV3Z2VIcWprT2NRdzNIbTlUTlZ5OUxxd0dNalRjb0RoNUpMbk1DL21qQXYw?=
 =?utf-8?B?T2xVQTJHMzBjZXNjRUxWR2QwZlVhcTJRc29KNjg3Wjh6ZU96WVdhVUhLMHRJ?=
 =?utf-8?B?SXlhOXoxRnAzSzYwem5ZeUNtNmRBKzlVVC9XUTB2L3h2aUJndG1ma25HK3JL?=
 =?utf-8?B?c3JhQWpacVBIeFZWTHJsc25RbVg0eG9iT1BpZldvUmxJcUNRdlVWM09OQUNv?=
 =?utf-8?B?eVJqbnFEZUZFSHhFZHBacDVPaXlYMFhpbWJNZ1JGWldLdG9vbkRYL2JyTkJh?=
 =?utf-8?B?UVlTdmpKZVowckxLTHVuNFdNY2dQV3ZReFpiaWdhWUViWUkzaXVYZz09?=
X-Exchange-RoutingPolicyChecked: nt//hYsU7Ac7V35IKHKqyKJUSVQu6HOFxFThbsoo5JkQvz6094otq5cqlmqEOgyI05IgRkUahJGITFi0FM5d6feCW84itgbWcOuXNBDXiIk+6K/Ln6gddzVV0pCvtFu5xQQh3tLJei+mpdwsTu3Vp+WDZKNnIOoG5Eyvfm3yoZfw/Za3mbokeRmHXCRWJMagMHdWjrcuVMlBgDkPGo0R9dinXNcvnrRei/OCv7nyISx0Ow/kcbnPPUci7OAIF98isxPd3srPh9mg5OdgY+MFxTERgLoZweXDGbLgM8vJ+HQnfEqNpCr5ySKO4KRncaBYGkzcsPKYtGnCE2+AwCYMKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a9d6b5be-1842-440b-2c68-08df5a9ae940
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:02:29.6803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wt0xJCHVBK16lLsBQl0kE2mV3UBKn1O5Ok0AE4WEy99+p4Q+G/P5UD26r/3FvxKUw2z7A2k9BrMc4pnW66kH3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9868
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


W dniu 14.12.2026 o 20:18, Zbigniew Kempczyński pisze:
> On Fri, Dec 11, 2026 at 03:30:59PM +0100, Andrzej Hajda wrote:
>> Stateful addressing should not be used in SIP, bspec 47629, 57045.
>> The patch does not touch platforms older than 12.60. Since
>> they are missing support for some 64bit operation they will be
>> handled in separate patchset.
>>
>> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
>> ---
>>   lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
>>   lib/gpgpu_shader.c.gen.iga64_codes.c              | 297 +++++++---------------
>>   lib/iga64_macros.h                                |  31 ++-
>>   tests/intel/xe_eudebug_online.c.gen.iga64_codes.c |  29 +--
>>   tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
>>   tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   2 +-
>>   6 files changed, 113 insertions(+), 250 deletions(-)
>>
>> diff --git a/lib/gpgpu_fill.c.gen.iga64_codes.c b/lib/gpgpu_fill.c.gen.iga64_codes.c
>> index dce3d4ba289f..bf905f87dd1f 100644
>> --- a/lib/gpgpu_fill.c.gen.iga64_codes.c
>> +++ b/lib/gpgpu_fill.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS c111f799d2e16a48b151d3b560a3aac3
>> +#define MD5_SUM_IGA64_ASMS f83fbf1f5b375a25dd9a2f45161fbc20
>>   
>>   struct iga64_template const iga64_code_xe3p_gpgpu_fill[] = {
>>   	{ .gfx_ver = 3500, .size = 144, .code = (const uint32_t []) {
>> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
>> index ab545b1a672c..ae67c5a67b7d 100644
>> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
>> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS e8a4a5e7e962d037f8d101329dd25f64
>> +#define MD5_SUM_IGA64_ASMS f4b5c47580e19f73c017d317a68a4e5a
>>   
>>   struct iga64_template const iga64_code_read_a64_d32[] = {
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>> @@ -61,60 +61,37 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 60, .code = (const uint32_t []) {
>> -		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
>> -		0x80000961, 0x1e050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x1f0c0000, 0xf0061e0c, 0x00800000,
>> -		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
>> -		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>> -		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>> -	{ .gfx_ver = 2000, .size = 48, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
>> -		0x800c0961, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
>> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
>>   		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>>   		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1270, .size = 52, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
>> -		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>> +		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80005101, 0x00010000, 0x00000000, 0x00000000,
>> +		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
>>   		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
>>   		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 48, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
>> -		0x800c0961, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
>> -		0x80032031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
>>   		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>> @@ -214,68 +191,47 @@ struct iga64_template const iga64_code_write_on_exception[] = {
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 64, .code = (const uint32_t []) {
>> -		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
>> -		0x80000061, 0x04050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0xc0ded000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded001,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
>> -		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>> -		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
>> -		0x84032031, 0x00000000, 0xf00e040c, 0x0080050c,
>> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>>   	{ .gfx_ver = 2000, .size = 52, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
>> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0xc0ded000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded001,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> +		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>> +		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
>> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded001,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>>   		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
>>   		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
>> -		0x84032031, 0x00000000, 0xd00e0494, 0x04800000,
>> +		0x84032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1270, .size = 60, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1270, .size = 52, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
>> -		0x80030061, 0x04054220, 0x00000000, 0x00000000,
>>   		0x80000069, 0x04058220, 0x02000024, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
>>   		0x80000040, 0x04258220, 0x020000c4, 0xc0ded001,
>> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>>   		0x80000965, 0x03058220, 0x02008020, 0xc0ded003,
>>   		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x81004031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x81009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 56, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1260, .size = 52, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
>> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>>   		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
>>   		0x80000040, 0x04158220, 0x02000064, 0xc0ded001,
>> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>>   		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
>>   		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
>> -		0x84032031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x84032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> @@ -377,56 +333,38 @@ struct iga64_template const iga64_code_media_block_write[] = {
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
>> -		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
>> -		0x80000061, 0x04050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x00000000, 0xf00e040c, 0x0080050c,
>> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
>> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
>> +		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1270, .size = 48, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
>> -		0x80030061, 0x04054220, 0x00000000, 0x00000000,
>>   		0x80000069, 0x04058220, 0x02000024, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>>   		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
>> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>>   		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
>> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>>   		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>>   		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
>> -		0x80032031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> @@ -499,56 +437,38 @@ struct iga64_template const iga64_code_media_block_write_aip[] = {
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
>> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
>> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x00000000, 0xf00e040c, 0x0080050c,
>> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>>   		0x80000961, 0x05050220, 0x00008020, 0x00000000,
>> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
>> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
>> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1270, .size = 48, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
>>   		0x80000961, 0x05050220, 0x00008040, 0x00000000,
>> -		0x80030961, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
>> +		0x80000969, 0x04058220, 0x02000024, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>>   		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
>> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>>   		0x80000961, 0x05050220, 0x00008020, 0x00000000,
>> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
>>   		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>>   		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
>> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
>> -		0x80032031, 0x00000000, 0xc0000414, 0x02a00000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> @@ -601,66 +521,41 @@ struct iga64_template const iga64_code_common_target_write[] = {
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 64, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 2000, .size = 44, .code = (const uint32_t []) {
>>   		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
>>   		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
>>   		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
>>   		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
>> -		0x80000061, 0x1e050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x0000000f,
>> -		0x80032031, 0x00000000, 0xf00e1e0c, 0x00801f0c,
>> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 2000, .size = 52, .code = (const uint32_t []) {
>> -		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>> -		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
>> -		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
>> -		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
>> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x0000000f,
>> -		0x80032031, 0x00000000, 0xd00e1e94, 0x04800000,
>> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>> -	{ .gfx_ver = 1270, .size = 56, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>>   		0x80040061, 0x1f054220, 0x00000000, 0x00000000,
>>   		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1f254220, 0x00000000, 0xc0ded002,
>>   		0x80000061, 0x1f454220, 0x00000000, 0xc0ded003,
>>   		0x80000061, 0x1f654220, 0x00000000, 0xc0ded004,
>> -		0x80030061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e454220, 0x00000000, 0x0000000f,
>> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x80004031, 0x00000000, 0xc0001e14, 0x02a00000,
>> +		0x80000041, 0x1e058220, 0x02000144, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80009031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 52, .code = (const uint32_t []) {
>> +	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
>>   		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
>>   		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
>>   		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
>>   		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
>> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0x0000000f,
>> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
>> -		0x80032031, 0x00000000, 0xc0001e14, 0x02a00000,
>> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> @@ -762,52 +657,32 @@ struct iga64_template const iga64_code_jump_dw_neq[] = {
>>   		0x84000020, 0x00004000, 0x00000000, 0xffffff60,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 48, .code = (const uint32_t []) {
>> -		0x80000061, 0x1e050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x1f0c0000, 0xf0061e0c, 0x00800000,
>> -		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>> -		0x84000020, 0x00004000, 0x00000000, 0xffffff60,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>> -	{ .gfx_ver = 2000, .size = 36, .code = (const uint32_t []) {
>> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>> -		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
>> +	{ .gfx_ver = 2000, .size = 28, .code = (const uint32_t []) {
>> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>> -		0x84000020, 0x00004000, 0x00000000, 0xffffff90,
>> +		0x84000020, 0x00004000, 0x00000000, 0xffffffb0,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
>> -		0x80030061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> -		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>> +	{ .gfx_ver = 1270, .size = 32, .code = (const uint32_t []) {
>> +		0x80000041, 0x1e058220, 0x02000144, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80005101, 0x00010000, 0x00000000, 0x00000000,
>> +		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
>> -		0x81000020, 0x00004000, 0x00000000, 0xffffff80,
>> +		0x81000020, 0x00004000, 0x00000000, 0xffffffa0,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 1260, .size = 36, .code = (const uint32_t []) {
>> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0x00000003,
>> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
>> -		0x80032031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>> +	{ .gfx_ver = 1260, .size = 28, .code = (const uint32_t []) {
>> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>>   		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>> -		0x84000020, 0x00004000, 0x00000000, 0xffffff90,
>> +		0x84000020, 0x00004000, 0x00000000, 0xffffffb0,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>>   	{ .gfx_ver = 1250, .size = 40, .code = (const uint32_t []) {
>> diff --git a/lib/iga64_macros.h b/lib/iga64_macros.h
>> index 9ccc8ebbde34..fc30d06b3e39 100644
>> --- a/lib/iga64_macros.h
>> +++ b/lib/iga64_macros.h
>> @@ -49,16 +49,11 @@
>>   (W)	mov (1)		dst.2:ud	(width - 1):ud		;\
>>   (W)	mov (1)		dst.4:ud	R0_FFTID
>>   
>> -#if GFX_VER < 3000
>> -#define SET_SURFACE_DESC(dst)			\
>> -(W)	mov (8)		dst.0:ud	0x0:ud
>> -#else
>>   #define SET_SURFACE_DESC(dst)					\
>>   (W)	mov (1)		dst.0:uq	R1_TGT_ADDRESS		;\
>>   (W)	add (1)		dst.2:ud	R1_TGT_WIDTH	-1:d	;\
>>   (W)	add (1)		dst.3:ud	R1_TGT_HEIGHT	-1:d	;\
>>   (W)	add (1)		dst.4:ud	R1_TGT_WIDTH	-1:d
>> -#endif
>>   
>>   #define SET_SHARED_MEDIA_A2DBLOCK_PAYLOAD(dst, y, width)	\
>>   	SET_SURFACE_DESC(dst)					;\
>> @@ -73,24 +68,32 @@
>>   (W)	add (1)		dst.6:ud	R0_TGIDY	y	;\
>>   (W)	mov (1)		dst.7:ud	(width - 1):ud		;\
>>   
>> -#if GFX_VER < 2000
>> +#define SET_SHARED_A64_ADDR(dst, y)				\
>> +(W)	mul(1)		dst.0:ud TGT_WIDTH:ud y			;\
>> +(W)	add(1)		dst.0:uq TGT_ADDRESS:uq dst.0:ud	;\
>> +
>> +#define SET_THREAD_A64_ADDR(dst, x, y)				\
>> +(W)	shl(1)		dst.0:ud TGID_X:ud 2:ud			;\
>> +(W)	add(1)		dst.0:ud dst.0:ud x:ud			;\
>> +(W)	add(1)		dst.1:ud TGID_Y:ud y			;\
>> +(W)	mad(1)		dst.0:ud dst.0:ud dst.1:ud TGT_WIDTH:ud	;\
>> +(W)	add(1)		dst.0:uq TGT_ADDRESS:uq dst.0:ud	;\
>> +
>> +#if GFX_VER < 1260
>>   #define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_MEDIA_BLOCK_MSG_HDR(dst, y, width)
>>   #define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_MEDIA_BLOCK_MSG_HDR(dst, x, y, width)
>>   #define LOAD_SPACE_DW(dst, src) send.dc1 (1)	dst	src	src1_null 0x0	0x2190000
>>   #define STORE_SPACE_DW(dst, src) send.dc1 (1)	null	dst	src1_null 0x0	0x40A8000
>> +#elif GFX_VER < 3500
> <, not <= ?
>
> I mean for 35.xx we use A2DBLOCK? IIUC since 12.60 we should start to use ugm.

In case of 35 A2DBLOCK is already stateless, so it should not be a 
problem with SIP, ie no need for fix according to bspec from patch 
description.

On the other hand I agree it would be good to switch to linear 
addressing for all archs, I have even already tried

it but since I have seen some issues, I have postponed it to separate 
patch. And 30 sends do not work with 35.


Regards

Andrzej


>
> --
> Zbigniew
>
>
>> +#define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_A64_ADDR(dst, y)
>> +#define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_A64_ADDR(dst, x, y)
>> +#define LOAD_SPACE_DW(dst, src) send.ugm(1)	dst src null:0 0x0 0x02128580 // load.ugm.d32x1t.a64.uc.uc
>> +#define STORE_SPACE_DW(dst, src) send.ugm(1)	null dst src:1 0x0 0x02028584 // store.ugm.d32x1t.a64.uc.uc
>>   #else
>>   #define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_MEDIA_A2DBLOCK_PAYLOAD(dst, y, width)
>>   #define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_MEDIA_A2DBLOCK_PAYLOAD(dst, x, y, width)
>> -#if GFX_VER < 3000
>> -#define LOAD_SPACE_DW(dst, src) send.tgm (1)	dst	src	null:0	0x0	0x62120003 // load_block2d.tgm.d32.a32.uc.uc  bti[0][A]
>> -#define STORE_SPACE_DW(dst, src) send.tgm (1)	null	dst	null:0	0x0	0x64020007 // store_block2d.tgm.d32.a32.uc.uc  bti[0][A]
>> -#elif GFX_VER < 3500
>> -#define LOAD_SPACE_DW(dst, src) send.ugm (1)	dst	src	null:0	0x0	0x2120003
>> -#define STORE_SPACE_DW(dst, src) send.ugm (1)	null	dst	src:1	0x0	0x2020007
>> -#else
>>   #define LOAD_SPACE_DW(dst, src) sendg.ugm (1)	dst	src:1	null:0	0x28003
>>   #define STORE_SPACE_DW(dst, src) sendg.ugm (1)	null	dst:1	src:1	0x28007
>>   #endif
>> -#endif
>>   
>>   #endif
>> diff --git a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
>> index e6427b5604ba..c9fe9299f4b4 100644
>> --- a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
>> +++ b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS 574b0a8fc7663205d08a40fd01652d70
>> +#define MD5_SUM_IGA64_ASMS 82ceedbb00ad1173e89c377f82308aa5
>>   
>>   struct iga64_template const iga64_code_store_sr0_0[] = {
>>   	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
>> @@ -21,29 +21,14 @@ struct iga64_template const iga64_code_store_sr0_0[] = {
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>>   	}},
>> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
>> -		0x00000961, 0x05050220, 0x00007000, 0x00000000,
>> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
>> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
>> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
>> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0x00000000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x00032031, 0x00000000, 0xf00e040c, 0x0080050c,
>> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> -	}},
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>>   		0x00000961, 0x05050220, 0x00007000, 0x00000000,
>> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
>> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
>> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
>> -		0x80000040, 0x04658220, 0x02000064, 0x00000000,
>> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
>> -		0x00032031, 0x00000000, 0xd00e0494, 0x04800000,
>> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
>> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>> +		0x80000040, 0x04158220, 0x02000064, 0x00000000,
>> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
>> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>> +		0x00032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>> diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
>> index 37560976e743..31346f8423a6 100644
>> --- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
>> +++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS 6a7e389099486480abcfab7fbf536427
>> +#define MD5_SUM_IGA64_ASMS 1863291fe5faacc38c45c89e6e1aaed7
>>   
>>   struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
>>   	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
>> diff --git a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
>> index a5bc7f1495ad..925f5c1ddf48 100644
>> --- a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
>> +++ b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS 31aabb33d87acd0369d32ac8d6696a7c
>> +#define MD5_SUM_IGA64_ASMS 7ab259658d8ab9850883dc009a65bb42
>>   
>>   struct iga64_template const iga64_code_xe_l2_prefetch_fault_prefetch[] = {
>>   	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {
>>
>> -- 
>> 2.55.0
>>
