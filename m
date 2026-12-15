Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0CF606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RSm5npfT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1093E10FF8E;
	Tue, 15 Dec 2026 14:29:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCDEC10FF89
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 14:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797344921; x=1828880921;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dMChr7ktADWdZ1XdpflAIvqc6reqjB0OAUXECiCOzN8=;
 b=RSm5npfTukDl38YU+XCK9aaVDORb8ntzIupNIcisuZlHRfu0axdbs6ci
 qNQbhrtP6lQ1XIan/Ml4YlkJoQ+lW/jDP1Hi4B/vIyO4RAOb7fqY7S9G4
 R1aOp3I8GyZTN/MDVxw6LE/BSRirQIBTX2z1y9oyY+KtpUuDfP5FAyGNS
 5v/tccz4aQCtqZCPDTbJ3miLn/hOWWOpBLFy8l8AoNl/biDy8EaAkhcqo
 07gBDzmIs8wfGNwhP2BUJxl+85x0WSpeSYwyN3Ct4UtXUECnrROOcRpoM
 jWzfZBnSjH1j1DdQCyVBFrDL2gfgqxPN7AQzGVxd/1aYdFiYfZ2ycI21L w==;
X-CSE-ConnectionGUID: 1jExBBGqRw+/II7s+owUww==
X-CSE-MsgGUID: V09Dw/lsSKGxG11yowu7rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6331907"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6331907"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:28:40 -0800
X-CSE-ConnectionGUID: 46m3UZOoQxq6bG/3gHZQwg==
X-CSE-MsgGUID: PogCfPW7Tpq9/Rivo4Pllw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16814775"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:28:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:28:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:28:40 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.66) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:28:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qn8cjycLLzH4d/jHZqah6N6NgQQ4eVA1KOJwexv07JkjsQfyvL50l2xEmbZf9fofEdfQJLr2jgMXH7A3R1D98R26ug50UcTO+F1+IRk5wxOvlGxqClqrFpFtRqrSHAsvRrus/SFOpR8S6Hv5K8QQnhHe+FpJsvMyN7hbXTom+Ks4ZT3zdRNUG+UY9YQ2eX4xVbyXaQuKQRH86dD+MfDBQ5xBojVmi2m+heeZo2OFgL2glHkJpFZDGZ9MtMxhZbx0e28ssItIYxPsbYKJXLFDAh8O65UdEjYHcCLAO/NeGNzmzmeeORJmtkP5Hnex9vj3mZ9UhH9WIc7dMZARRHLRVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dMChr7ktADWdZ1XdpflAIvqc6reqjB0OAUXECiCOzN8=;
 b=jyeLdEwj7POyPQ+B54ve6uf+Z3U/dWl1by1YkjauR/BoSvx4S8FZw9+HcyHx4+jpFWDLnRrSTh6EzQm7mIwapk0Z8STmfc3iJPMg81YpiOzh9Nw5BZy/9/Hs7kg+rl/QXTqjiEoqzmdu1fiELGsgNpgnB8uI9TUyXgflKP7SmrW6s0WzVqpCcR6wZAPUPi1Z7U9cirdLNPkMeuy8T+u4TzJBy6lIXNLGqSpiTRwlZRYLTKmq311QF9wAkHAfneDI3USVtKPbkb7L6uHSrAEaf8vI4huqQk0uqw/4+gu7A0WulgFT3EMtUJeIDPQzDk01cEXSH+sGx5lYlLd9UQnOmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by AT6PR11MB072844.namprd11.prod.outlook.com (2603:10b6:170:10a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:28:32 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 14:28:32 +0000
Message-ID: <a3b2bfc5-f9f0-4013-9431-aacc8b07adaf@intel.com>
Date: Tue, 15 Dec 2026 15:28:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/16] lib/gpgpu_shader: Avoid overwriting shader
 registers in SIP
To: <igt-dev@lists.freedesktop.org>
CC: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-16-93a5a8f34274@intel.com>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <20261211-xe3p_lib_changes-v1-16-93a5a8f34274@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIZP296CA0025.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:2a8::15) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|AT6PR11MB072844:EE_
X-MS-Office365-Filtering-Correlation-Id: bb55efac-668a-45be-68c2-08df5ab7b1c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Te142C1XsEMUwtoPBKtJTTo74iaqMxutp5R8AW5IKu313kTYwsPKnt2GSQ0/ibjqat+k/Zql9vXfwYuNzkmKgFKyHtX2zo+zLorVlsN6OpwyBXxANTD63DCXzBteLTtEPSczNsRBOPUxBkBeLcGcVXMhMqeQNiqhmxXu+Sy+gm172YBSyDHmJB5przzSoRTRYDLk+DNiqosZSi699a05Kut/wJ6IfrJrKWrx0nxC/GerMoIkbkTIxKP8vKi7lOZGqsoq8NDav7/kue7mDTndCq9tvYmXZYGHNOeAbW1LvOqupj9vq6M1Fwczavbo0ySI97bHQzh4mYwRbJFynsX9pHnuAHES13iPuyVpdJuHmJVdN2H0lR30Q8gja08W3UELtxZ+sGJBAIrxtSiaOJw6luhfahVD4ZXj1I+9Z88c5OUfAqMijQSTMaBvrjOuqcg2EL6gYD79xj1s2GzP3/9b1cYbiJ83yv4yOpf7nmWe/OoyaM0ti8PNENHlcX1gQfUOAN6goQ8+SOkAhUgAk2cJAWGppRJx5YYAt6bspEQu1dVoPFJvKtiAyMNLc39UdZjD9MP4qvYcFg9ztSzs4HpWjF5FsCLrr4RTPYsqwKgB60esPfZ0P3mpjIG5upmNnO2a9GOLhS2hZzMPEfW6E4cBbSLkQzGF0trVkGvMrT9/GuU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckZLbHRwOXRLWkFDVUVtUWFRNU1DQm1ENTNUTmVXajBWM1NLZE8zZGx0OVo4?=
 =?utf-8?B?RDRENWQ0UnVic3BHaGNPczlIY2pZanFINUVtNFNhMmZsemxLQ1ZyeVVkMDdp?=
 =?utf-8?B?Z0JncHNvc0FjeHBrTzRta0craUtUbzBLUU11azd1Y213UzhvTlQ3eTBBcm9Q?=
 =?utf-8?B?c1cyTFpWMEJBcXJja1pCWndLQmZPT29Gcmk5ZXRMV1lJZHJOMEprT2FQTk5W?=
 =?utf-8?B?MGExMkdidVlhZVJoUWFpNjlsbmVSWTUrU3RkZUF3Nks0MWpLejNTYU53VmY3?=
 =?utf-8?B?NGhvbDkzaERMdDNMOFhFU0I4bW5VVHhoTkNDbTllSFR0dXNlb0tyZmkrdTZp?=
 =?utf-8?B?eW5ndGtXbDlHdUY5VFFib2hUTUdUQnNhM0hsNjlYdWFuanR0MEpKYXV3elVn?=
 =?utf-8?B?Q3hEWWtNZ0QyMGVxRXBqRVZtWHhqUzFSU3dlcjh4anVoS3ZsL0tWY01vVWlK?=
 =?utf-8?B?SlUxb3JCNzJyeC91RTdXSERQK2YzbDhnUkhzdi9aVnk5S2xsdjdXRXlydUxR?=
 =?utf-8?B?Ulc2TFoxNHBIUGhFREJ4NWpsNDRMbllXeHpwQXJvcXlnTCt3aE9zK1RPaW5R?=
 =?utf-8?B?UW1sbFNDczBmSFpTV09EQ01wOW5zdmY1YmFTY0tmeHhKN0Nqc3BWdGhGTUZH?=
 =?utf-8?B?Q1d5S01CczYwNTVYenRFZWF0L2t2S1JXSUxjVTU0bWUrUGw0TGJrZ0R2Z3B0?=
 =?utf-8?B?cy9WMkpjNkl0czl3SHp4YVVjSDRLVUd2V0lRblM1ckNsVVphQXVVWDZaMEc2?=
 =?utf-8?B?Mk11QkcycEZ6RndFbm91UVBYN21QcE0ra1FmaEQwdS90eHZNQ2VaNkwrTjFV?=
 =?utf-8?B?clFDVDBVMDZTckxqTjFYM2xnY2J6eFlFbTNaR080T0JpVUxubW8yTGdtZmh5?=
 =?utf-8?B?QVlxeXl5WXV6aUNzMUw0UVc3d3dYajBwV3Q1WFAzaXYvdklsb09qaVRDaWgw?=
 =?utf-8?B?SHZzNEFUNGNVbHJBd21ZWm9Ub3dXNVdhRUVITW1QTUY3RjVmUFFaeTE1S2h3?=
 =?utf-8?B?Ykx1ZE5NRklVVy9Nb3NmbjlvOUplZncvSk5odzVqRHlUck5LbVhRaFlSa2do?=
 =?utf-8?B?RUNEZFVCc0lDME13Q2hUa3lmYk4ybEJUY2YxNHR2Z3Y2eDJTT0ZzRm5FSEkz?=
 =?utf-8?B?NWEzTGgvOXR5VHZlcDN5M3FGcllra1V3STYwaDN5VTlSQ0czeHZBOUZlaVBN?=
 =?utf-8?B?djZSUm1pWlQ0bE1pWDFlVGFmdU9hL0dCQ2JCWldnd3RYbGFHZGVLcUtDVk9U?=
 =?utf-8?B?YXJJWllUQXZwd0xmZkVLSmIzUnBhMG5ycXZKTFNsd1NUekNxcmFpM1VzMXB3?=
 =?utf-8?B?TkMweWY2Ui9ORXdMcTBIb0N4SHdsTHl2cEZHTnhEVXZiTDBVOTFXOHRqNWRw?=
 =?utf-8?B?dko0bk5udnljMTI4Y3ZtWlVucmtXSTBlL2IyVUkyRnM0ZXhFZzdhbEgzVlYw?=
 =?utf-8?B?enFiSkg4Zm1tYXo5OW8vRHNkRjFyeVRIRlpxYllrQ3JlN081bDBoRGpCNEFZ?=
 =?utf-8?B?enVwMHFYdzkxaFh3aTAxK2ttWG1URTl5Z0Z2NDc4OXY4TUZXd2ptT3pZWjh0?=
 =?utf-8?B?ZVFkMHN3K3hTYUdEd0dRSndkZ1FUSnh4clBYQzFWVzAwYWgvaDFudWptbW9W?=
 =?utf-8?B?bnRGQW5VS1lHTDRha1F0bjcvanhja1E1Vkp5WVFFVjNvclNwVXNJMFJ4amxH?=
 =?utf-8?B?cXJMbnRrWld0cklyTkZyMlQvNlZadXdaUTJlb2o4R0ZGSGQrUXY5UDhMN1Uw?=
 =?utf-8?B?NHZXWHlvWjlGRDFiNmtaaFNxb1p2a3hvdXIxRTNFUUlvSXlwUEt0c2krclBx?=
 =?utf-8?B?NnhiYlVEbkZCM1grZG9EZ0d5aGZTU2JRblJKY1k2d0F3Z3JTWUFjbHNuS1BV?=
 =?utf-8?B?UlF1dVN2SFM5WWE3alNScVl0elNJcWEzVzhBdytuejMyUDR6STJZVTFuWWI5?=
 =?utf-8?B?TEJ2VU9RdVJvWUlnZEFDbVBSK2xnTGJzQ2REblJ1c1R0ejNpVVRFN0ExbXAx?=
 =?utf-8?B?ZWlEOC9WRGMzSWkvQkh4ZFl2dGpLWmFmUk0xSDk0RGdZM3REZ1lTRjNzSjht?=
 =?utf-8?B?L3lrWWRqOWR5L2pQVWdPeURFVzlFTTVHQkNDeGt2aGRqdk1jR2I3cjhaQ1pE?=
 =?utf-8?B?dEMzMkxTbG1QbHcvbk5mSGNMSTRZNERVZnI4MkZ1OEd1UkluNkt6MjNxVkNa?=
 =?utf-8?B?YmVZbi8veEtyZzlYaitjbVZtVWxQbkQ0d2tpN242aE1abXkrZW5SQnI0YnZ5?=
 =?utf-8?B?dzN5aHpaWEF0TUp2ZzdKaGg0SmJqQWpYb1doeGNMTzFjQUFpeFJqdG4wdk94?=
 =?utf-8?B?ajFWSm4rbnI3WmhuU3hOK2dBeUNHSjVzOHRIWjIranF6NnZvSnhlZz09?=
X-Exchange-RoutingPolicyChecked: jEPRBG+CdjDuCfu6dGKGO+4UKxgduwh+AHSckVNN6HTUWZKQP9oH017+a3MkdKQRGmkawvcvqzdQhvPhV/mIbdJZ0GatIAIF/BUU3CA++osDTDbw1qAUGhEB3KH1YVCQ/dPS19rZENH6HBp9q0IEsx+LfshDIeLG6vEa1rGmjFIbQLO01vRQnwq9cb9LhHbex4sdDh60q+9HjitU3sPimCrJ6QpNT/8ulWfsfr+WxCd3DXUZWzaHCkxusS2ARPjkqBIy9tC0rOd0hOM+NNRWwL/SgqyfJp7K7cwuhBdzb+g2iyPUAuWH+LKjU0I4eFSouokAwbsrThMRHBuksrMTxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: bb55efac-668a-45be-68c2-08df5ab7b1c1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:28:31.9426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VjkERe868rclc97kjfSoiWBBWtB4s2PcfmFqJl7LcrS9Pa9KyoC8z5WmPfy5DdRqIN4bvpc2yC1T44g4Bedhzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR11MB072844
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


W dniu 11.12.2026 o 15:31, Andrzej Hajda pisze:
> From: Jakub Legowski <jakub.legowski@intel.com>
>
> The SIP reuses r4/r5, which the application shader uses
> to calculate store addresses and hold payload data. If an
> asynchronous interrupt occurs during address calculation, SIP
> overwrites values still needed by the shader after resume.
>
> The SIP epilogue also overwrites f0.0, potentially changing
> the outcome of a pending conditional branch in the shader.
>
> Use r6/r7 for SIP AIP stores and f1.0 for the end of SIP
> to avoid these register collisions.
>
> Signed-off-by: Jakub Legowski <jakub.legowski@intel.com>


As authored by Jakub:


Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>

Regards
Andrzej

> ---
>   lib/gpgpu_shader.c                   |  6 +--
>   lib/gpgpu_shader.c.gen.iga64_codes.c | 94 ++++++++++++++++++------------------
>   2 files changed, 50 insertions(+), 50 deletions(-)
>
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index b617dd2761a8..461b1f6a4292 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -756,9 +756,9 @@ void gpgpu_shader__write_aip(struct gpgpu_shader *shdr, uint32_t y_offset)
>   {
>   	emit_iga64_code(shdr, media_block_write_aip, R"(
>   // Payload
> -(W)	mov(1)		r5.0:ud		cr0.2:ud
> -	SET_THREAD_SPACE_ADDR(r4, 0, ARG(0):ud, 4)
> -(W)	STORE_SPACE_DW(r4, r5)
> +(W)	mov(1)		r7.0:ud		cr0.2:ud
> +	SET_THREAD_SPACE_ADDR(r6, 0, ARG(0):ud, 4)
> +(W)	STORE_SPACE_DW(r6, r7)
>   	)", y_offset);
>   }
>   
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index 2cc983f688fc..551f0537e5c5 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -423,79 +423,79 @@ struct iga64_template const iga64_code_write_aip[] = {
>   
>   struct iga64_template const iga64_code_media_block_write_aip[] = {
>   	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032033, 0x00000000, 0xf002040c, 0x8007050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000961, 0x06050330, 0x00000104, 0x00000000,
> +		0x80000040, 0x06258220, 0x06000124, 0xffffffff,
> +		0x80000040, 0x06358220, 0x06000134, 0xffffffff,
> +		0x80000040, 0x06458220, 0x06000124, 0xffffffff,
> +		0x80000069, 0x06558220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06558220, 0x02000654, 0x00000000,
> +		0x80000040, 0x06658220, 0x02000064, 0xc0ded000,
> +		0x80000061, 0x06754220, 0x00000000, 0x00000003,
> +		0x80032033, 0x00000000, 0xf002060c, 0x8007070c,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>   	}},
>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>   	}},
>   	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008040, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000024, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008040, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000024, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01440624,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80009031, 0x00000000, 0xfb08060c, 0x00a0070c,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>   	}},
>   	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>   	}},
>   	{ .gfx_ver = 1250, .size = 48, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008040, 0x00000000,
> -		0x80030961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> +		0x80000961, 0x07050220, 0x00008040, 0x00000000,
> +		0x80030961, 0x06054220, 0x00000000, 0x00000000,
> +		0x80000069, 0x06058220, 0x02000024, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x80000061, 0x06454220, 0x00000000, 0x00000003,
> +		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
>   		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x80004031, 0x00000000, 0xc0000614, 0x02a00000,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>   	}},
>   	{ .gfx_ver = 0, .size = 44, .code = (const uint32_t []) {
> -		0x80000161, 0x05050220, 0x00008040, 0x00000000,
> -		0x80030161, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
> -		0x80000140, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> -		0x80009031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x80000161, 0x07050220, 0x00008040, 0x00000000,
> +		0x80030161, 0x06054220, 0x00000000, 0x00000000,
> +		0x80000069, 0x06058220, 0x02000024, 0x00000002,
> +		0x80000140, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x80000061, 0x06454220, 0x00000000, 0x00000003,
> +		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
> +		0x80009031, 0x00000000, 0xc0000614, 0x02a00000,
>   		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>   		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>   		0x80000101, 0x00010000, 0x00000000, 0x00000000,
>
