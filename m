Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6409606A336
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFgtpdIg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97292112A72;
	Wed, 16 Dec 2026 16:03:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1130E112A7F
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797436968; x=1828972968;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Z8UeEYf5iwoeSCZo4008dppF3GOEHhtfipy/U9nR29I=;
 b=LFgtpdIgbSASBmnOsaz+hZgaYzR9zqYmGZpf0a1ORxahC1UaHp1H3Lk0
 hN/NvMK1f3ox03j/Ixk9qsmVHtQ3LynKgpRWcEj7JDmc2VWZ2gWQo9mCS
 jHRg4CNkcF/quI9VVl4zoISyCUx4MV2LAzhyRwrcf4gWQTTHVFL5WGv1c
 ++5KGZNuGK6mDjb8Wi/Rd74n3E6+G78cm+UK9riJmn8QLT7hLeJBeSMIV
 FLMW26Od+HNUZLTfIzzsDtVHG3LEYRW2A5NKj3opKXCiTXjAchFnzm2Xt
 HWmWyTQxn91jVIr/NAdRaOaksQ06O356TGhuUlTOW7PmvBX31mEpykXjq Q==;
X-CSE-ConnectionGUID: nL0VkNqMSRu8MP6WrxDPNg==
X-CSE-MsgGUID: X2LpV7hbRmiY7mAyuO4fJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6453724"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6453724"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:02:47 -0800
X-CSE-ConnectionGUID: hcapXp8jQq+TQ36XRxTVHw==
X-CSE-MsgGUID: Re8l6vfmQd23slizpbvbrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17553575"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:02:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:02:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 08:02:45 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.63) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:02:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LGKAerLnnsNZ9m5y2uM19GzZhHpLXLrbDbEQ83oBi/CcYr3Jpssipz+Z1qZ9N0heCWyMctksYPvTJ0f1e8bnRwYyPrQTVjRjBqkk04repkjtSNEoP8tplIDpnAM6a5pnG8AF7y8L7Vw72L+En6/IchLKOcbfBrRMQ7qEX8zIFkm9UWvEhdLJYTqpk8B4OoyfC7GgEzudwKJ37i3bgOJnnxWX+zMnnN/N64CQLbHSDo690AmN6hI9JmuwjEYVB6Hek8L2q1XL4G/gvjzdN8cKZXAiNW1gzVdtVK3RCEvC7pM4VFLR2R6049cUtLeM5pKEvYIj3ocX2u6lo9bwWBSzxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8UeEYf5iwoeSCZo4008dppF3GOEHhtfipy/U9nR29I=;
 b=gWRNW0dFxu36BtIjU1VYar++pHpzFRGIVz96RqVtgeGr3gOzkWFuDg62v8mziKDwWg71/TF7Kt/O4zflysjQQFNsQhPxidyqXER7QLpoCRmYjS38m4J3fC/Na2RSLSNTtPV5cBtUwYwtRLT89OPW2Sb5NqSHILOwgHjwvWl2cgTYtE4IuwZomkEemXw7aKkggQU1XDKA32m1CkzIzEdFvV3zP6IPV/bdX71X+tVY7qXsHqoF0BAB+GlNymcREhK88jSVisEXISr6hV2lOuujgfre0p0ImMt6srv83o0DPIYcJtFEQgISotg4r2nkb5bOA9Ed0YByCTp/UEEX686VSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9304.namprd11.prod.outlook.com (2603:10b6:208:57d::5)
 by SJ5PPF8225D2149.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::83a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 16:02:42 +0000
Received: from IA3PR11MB9304.namprd11.prod.outlook.com
 ([fe80::6349:cd26:d23c:4ece]) by IA3PR11MB9304.namprd11.prod.outlook.com
 ([fe80::6349:cd26:d23c:4ece%6]) with mapi id 15.21.0688.011; Wed, 16 Dec 2026
 16:02:41 +0000
Message-ID: <624280a7-9654-42d6-b779-d2d929db5582@intel.com>
Date: Wed, 16 Dec 2026 17:02:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] intel-ci: Update VF and VM blocklists
To: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <ramadevi.gandi@intel.com>, <himanshu.girotra@intel.com>
References: <20261216115650.33786-1-venkateswara.rao.muppidi@intel.com>
Content-Language: pl
From: "Kolakowski, Jakub1" <jakub1.kolakowski@intel.com>
In-Reply-To: <20261216115650.33786-1-venkateswara.rao.muppidi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR06CA0165.eurprd06.prod.outlook.com
 (2603:10a6:803:c8::22) To IA3PR11MB9304.namprd11.prod.outlook.com
 (2603:10b6:208:57d::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9304:EE_|SJ5PPF8225D2149:EE_
X-MS-Office365-Filtering-Correlation-Id: 2943f2e9-7a2c-4fbb-354b-08df5b8e03b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|6133799003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: WMwOgD+NqS+GF9ymFkbD7iW30YHgwrXYuhkrZAtzRMldPHaGUdV2ntIaK/flDihiU2pvkQiXrOtegy1cPLMC6s/fOOzwPybfWykTyNEwOanpEaR1qko/zMmrn7aU/jhUgUaiIOv4liiCZ1QE6xbAoJN3/buAqbl7dGE4xamwxUKfY1/q3ZdzY00o42kiLNnrqIfGRlf8jtkA9t2LoG0U9gC5y+T9k3TeiKqFufJkrqWdmkm5STG1pTUYN3LL8gGVE+0td+c0gla7C/9AYCfHl09xc8Qup7AeQlvgLP3t8cGYKzuQbAzLh62owVRUDxYn/L2bBE/0s08HE3K4EiKBxc4hdM+UemOwkUz2+586m8jQrNoaK2qGL72mCecg/C4qceuFE07wUFD3bB9sgfKX65NMSG5rAIj+e7e3uHdoSe3A2Fzb58TYHs3OYaqdJN2VVGaYZ3ookIT1Nl2jGpJaezqFGyhGhJyXGTtf2iM4sk/j53OkUidVvz5reZmVoIQx1Ug7qopR6X3/S7jmuRdkdFRwZQ+5puxhpPVch0My/7tLgHNAF+VAihhQDWDZXkbS0+uvJegII7MPqdYZVhgylxj0qT7YhFipzto8uHHhpmLGw8v3IxR5abKuhC7n2wsreNhpuL9LPKX+y7sQLWuXRykGKWzTQTqAhAO9NB4CT4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9304.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(6133799003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXYrSjFnSDFqY20rSjZGbnhKN1U3dmJCcGhlM3ZEeWErY1BMbWVMMFVHaXpM?=
 =?utf-8?B?bGxaaTlGR0piYk56V1NSNStlcDJCRzU0TVZYNERuckZaVXhZdnppVjJaWTdS?=
 =?utf-8?B?U1lBSnJlNHh5c2RXVjBNMXpNdVFPejlKc3grL2NpNXFpUlV1TVc5UXRzajhU?=
 =?utf-8?B?VUhndU90SEQ3MzYyenp2SUtPWlV5NzlocDJONXpZVk5BeWZjODM0TWEwYzB2?=
 =?utf-8?B?L21qQTZBV2pJclRERjI0ZjZIcjFoU29CM3kxOWk2UjdoS001bVY4dDRxNWFY?=
 =?utf-8?B?V0xxaTIvUERMYUNRSUgwN09ocUNJVWRIUmFEd0FnTG40dGZ6ZnUwc0xhRkFI?=
 =?utf-8?B?TzNETUZvdjU1WXhSUHpyS1phZFJ2K1NNdjltaTRTZGNwTTZMMWM0T0pMUkNE?=
 =?utf-8?B?eFdDUVZONFJMOEJpQ09hM0lWZkVEMTlRS0F2TXJjYyt2cVl4R00zRkxTbDdj?=
 =?utf-8?B?RTNwUXE4cGlnQjRGM1VFdTMrNkZuT29JQW9zUGw4NDZBYjFqMDhXWFFHOWlD?=
 =?utf-8?B?MEF0RTBRcWlWRUIrWUZIYU1CLzZBSmhEdHluRjBlL290UVA5MUZFenYvclZY?=
 =?utf-8?B?VEJpK0RLUW1ieHhwcFhHeE9wZHhoVUJSbU1uaWk2b0JuOU93bEplSTdNemkz?=
 =?utf-8?B?WXROblUxbEU5cW4zeCtTWjliVllQckE5MWQ2ZEwrek5XOHExQmxXV1Bxank0?=
 =?utf-8?B?Skd3T1R0cExOaFAzUXpudk9sNWxVVEswcXplaW9DcGpUOG5MYXFHZHFtTkdU?=
 =?utf-8?B?NjJjQU5ackR3Z1BsenphekwwS3ZKMTNsZ0ZiYjQ0dTN6c3NqQkJqRWg5MkQw?=
 =?utf-8?B?RFNnZzBDTmVzUE1QZVRGNzk3ekE1U3NnalRzclNVdk1JWFVhVFpVRkpKNkk3?=
 =?utf-8?B?c01OQjd2QnJWQjJsdFl2djc2ZUU1Y0lZaVJVR0JzMll6T3dkTmxZZTVqZHlq?=
 =?utf-8?B?djJyMVpVVVNLcENMZU5NZmt3NytMZzVMNHptN0pyN3NHeTdRd21YS0hQMU1n?=
 =?utf-8?B?alFBNEN6WXZNb0o4blN1b24rUnEwUEI4NEhkZ3A1dUpsQm51MEMrMHc1ZmxQ?=
 =?utf-8?B?cjVVcE1LZHFyYUs5TmtXbGlWUEFscVIxQ3k3UDEwLzVIL2Jiby9ZYy9RaWIx?=
 =?utf-8?B?Z29SaXh0Tk5VZXlRNjQvYnBxcndNTnc5RlZaaUU3NUMrOTlOdWl1WHdKRlJE?=
 =?utf-8?B?dGJmWDIyN0IrOUF1YndwaW1TV0lEbnFBd2lqTHAwSElGNmFYN01vTkR4MXdn?=
 =?utf-8?B?cDUxY3dMN1BlaCtUNVRoRytENGt6Z3BCTkU5Tmg0aHpUUm52M2ljcm1YTGY0?=
 =?utf-8?B?UERUa1BvOFl5MHJyL1YvcXVTQ0cwVkZsNzhXajNyL01keFdSYk9LcXdxRjdZ?=
 =?utf-8?B?eHRjV0ZLZGk1OXQ4cllkd2JsK3phYm9tNkY5UTFmQ3diK2duZmE3UWROL3FZ?=
 =?utf-8?B?eWRQdHZUN3U1eDFJV2IwR0I3L2JmREh5azlia2F6ZWVkUmRydDlrTFQ3RitI?=
 =?utf-8?B?eitzMS9SdFpDRlMwVlZyNkh0ZUpRRUdRbHNLNzVCYmlyMHh4bERRNEF3RFUx?=
 =?utf-8?B?T255cVlTaERBNkJKOUlySE1hQTY1VlI3bTlpeWtkSVlFdEdRbkJLbno0N2VC?=
 =?utf-8?B?Qyt2bXM0bk82ZmhIb1ArTU5IcFp1RTRQVnNCck9nRFlaTXA3Ymp0Y3k0QnAw?=
 =?utf-8?B?dE1qMkZtOTdZMHFjTUtCa3J3akMvanhwZ25FOFJmam53dWVPak1tWHlXcDJw?=
 =?utf-8?B?cEpIYnZGajV5NHFRVHJ6bTdlWThpb3lDSGo3NHNOenFBYzA3RHdnOTJiSGR2?=
 =?utf-8?B?VjdWN1NDWWF1aUlmUEFyVG5hRmNTMjFRR0xScTZSUFY3NWcwUWQ5OUY2Q09n?=
 =?utf-8?B?NURMZ3hTcDBmc0JhTXNvVUdxVFZFRHBsTk52R1Y4c1BUQndyZGdFTUx4TFQ0?=
 =?utf-8?B?aE1RQWtiVUdDNkhIOFVQcVF2Wk9RRmtNQnJRNHl5REpaRGIxSncxSjVhcVBH?=
 =?utf-8?B?eFhKd25DUkFhMEMxZVpRak42ZFdXM1FlK3VOc0NJcVdXdjVEb1RrTnc5ZWtK?=
 =?utf-8?B?dDU4dGZ4UEZCRmpKSEZ6cGUyTzlORVlLQ3dzSXhXYnVsd2VtdW92ejdQY1Fj?=
 =?utf-8?B?T2p2bThKL0k0V2Y0RUpRenpheEtwTHEzUUo4M24rVC9BNnh0NGh2eGZFekcv?=
 =?utf-8?B?YXdTbjdoUGpDc2NqMlhsTVhIbEdHYXVDVEY1eHA2WmEybGhWQWUrMXdGUzRR?=
 =?utf-8?B?UG1EdmMxMkovTHFDakNqelhsZmYvR1NIdjcyaG5aZVRnR0ZZbDZBck1pdTdv?=
 =?utf-8?B?VUE2cUlmeFovbWhSR21SRGN6MXFWbk5zdkV0cWN3UUFIOGdjODVraktmQyts?=
 =?utf-8?Q?RBHUAfGNftZ5TfN8=3D?=
X-Exchange-RoutingPolicyChecked: D8A6ll4PtEJfbaZt6kjU5j9zQAshN/rC/u9/xBE2jBUoBYNouawTzgpxyxmQTWYmJ06YiJmh8RilQZhYGJQtkneBA6eDlbxBpmHRFcTfROot8dPt0gn2h0u7fXV2c8/QhD9IhsvQv3+kVAtQLCUGn8oDZXV3nYc6BZvc8mPJEousB5ZPrOFF4z6CKYZ3qAdNsRxGrQDv36oZX5No/M/aFLFk/ov9NP0gqYM/jTmip8EO50vHu82k74w7OQwObi4AY+UR4YkQfviOyUlLOClQcdeyeE2sfFffBuLd6yiWquoYir6GWkUmkkJu6F1BCFyRXzvDsKKe3sPn7qu1z4z8oQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2943f2e9-7a2c-4fbb-354b-08df5b8e03b5
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9304.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:02:41.7689 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 117c8JIO4MEylmr++NEvgEDh9vqvO1KnoPnnajFL+RXNpVIJF1B9h9NAU1HpagOKYXh6owpyVpZi5KETxADNgfTJr1CpaYPJZ1ENU1NxrkI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8225D2149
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkateswara,

Just one thing to change, described below

Thanks,

Jakub

On 12/16/2026 12:56 PM, Venkateswara Rao Muppidi wrote:
> Add enteries to the xe.sriov-vf.blocklist xe.sriov-vm.blocklist
> for tests that are expected to skip in SR-IOV VF and VM environments
>
> - xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?: context restore
>    is not supported on VF/VM.
> - xe_ras@gpu-health: gpu health sysfs is not available on VF/VM.
> - xe_pm@d3cold*, d3hot*, vram-d3cold-threshold,
>    s3-d3(hot|cold)-basic-exec*, s4-d3(hot|cold)-basic-exec*: runtime
>    PM (D3hot/D3cold) is not supported on VF/VM.
>
> Signed-off-by: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
> ---
>   tests/intel-ci/xe.sriov-vf.blocklist.txt | 15 +++++++++++++++
>   tests/intel-ci/xe.sriov-vm.blocklist.txt | 15 +++++++++++++++
>   2 files changed, 30 insertions(+)
>
> diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> index a1d4b4e7c..964d02acf 100644
> --- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> @@ -84,3 +84,18 @@ igt@xe_pat@pat-sw-hw.*
>   # VF does not expose intel_vsec crashlog and telemetry in sysfs
>   #
>   igt@xe_pmt@.*
> +#context restore is not supported on VF
> +#
> +igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
this is good
> +#
> +# valid Skip: gpu health sysfs not supported for VF
> +#
> +igt@xe_ras@gpu-health
this is good
> +#
> +#valid Skip: runtime pm is not supported on VF
> +#
> +igt@xe_pm@d3cold.*
> +igt@xe_pm@d3hot.*
> +igt@xe_pm@vram-d3cold-threshold
> +igt@xe_pm@s3-d3(?:hot|cold)-basic-exec.*
> +igt@xe_pm@s4-d3(?:hot|cold)-basic-exec.*
This we should do differently I think - we already have a line with 
'igt@xe_pm@.*d3' but that line is missing '.*' at the end so any test 
that has any text after 'd3' in the name will not be caught by this 
entry. So instead of adding those five new lines and new description, 
change 'igt@xe_pm@.*d3' line into 'igt@xe_pm@.*d3.*' and change comment 
'PCI power management capability not present in VF mode' to 'PCI and 
runtime power management capability not present in VF mode'
> diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> index 788adf5c6..7205b69a7 100644
> --- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> @@ -81,3 +81,18 @@ igt@xe_pat@pat-sw-hw.*
>   # VF does not expose intel_vsec crashlog and telemetry in sysfs
>   #
>   igt@xe_pmt@.*
> +#context restore is not supported on VM
> +#
> +igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
> +#
> +# valid Skip: gpu health sysfs not supported for VM
> +#
> +igt@xe_ras@gpu-health
> +#
> +#valid Skip: runtime pm is not supported on VM
> +#
> +igt@xe_pm@d3cold.*
> +igt@xe_pm@d3hot.*
> +igt@xe_pm@vram-d3cold-threshold
> +igt@xe_pm@s3-d3(?:hot|cold)-basic-exec.*
> +igt@xe_pm@s4-d3(?:hot|cold)-basic-exec.*
also the same change for VM blocklist
