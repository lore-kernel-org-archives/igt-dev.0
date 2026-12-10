Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6137A606A329
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VKVhJ5Kj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 164F9112857;
	Thu, 10 Dec 2026 10:45:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8492410F4C9
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 10:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796899439; x=1828435439;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=//iN1lDeMPbtJsSR9lzHgiITnM5cyuxhyi1/SfKgEeM=;
 b=VKVhJ5KjZI3p/mmW0F9VmFIqz863mRKnl8fVfozbndqZtJLVJcGGoNu9
 GD8RkR61Z338MdXAmDiWywxdm3m3/Xd5itL76IH35CB8Q9tICnp9KylcA
 3iRktKEd84ECaJeqmlQyuGB494Ee0bz5opecVsHZg1A2XFuR2lHdnApjd
 PKOGwcwN4mz5WPx3eTDW/R4/yq3TtksRfR4XC0T7uOHRLWEXoSg/txfOT
 s9+IeOv7cWlu/N/aEjkDGn2sVolo6AQtsMhia2zGO3ESYC/ZBEAKDJZbX
 ThaMRgsWuPS6QmFuOuZ7Ufoy3Wyy/qXqUTrj+ibpP/w+vPUMidBRWhMRD g==;
X-CSE-ConnectionGUID: 90wZZx5aTg+r9bmvikFDTQ==
X-CSE-MsgGUID: hB5AqXGGRCqGaj04erpQmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5902024"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5902024"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:43:59 -0800
X-CSE-ConnectionGUID: S9bH1ipwRRadgnxKm4XjOw==
X-CSE-MsgGUID: myHKiHlRQ/eir+UG+8WGRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17502132"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:44:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:43:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 02:43:58 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.21)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:43:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RJ+zzFjGNi5peyKHGA8qPSv97aIATdn7mm595hWp/J+4ITZSY1/scInZMgTyEDNx7iK4aOKgzWutg76/ceK0ZJ2v9qvetlN3FW7IDftX/xNrGxhzcYNRrmnYZUIu+nruvkDVaa9FaxhRc1P8iI4glIvG6viTKynQRFX58H0dmn1gf0IzQ/eH2TQV4jhA+S2G+Z0xC4ZhyiIw0zrBRehFwK811kIfY8AHlDR/gIY4Ox9ZR1NU59M1gbSgSohR/CKE7nX7c5HMNibRORckB+gbqqsRoy41gc2supDWvbdtCp7h1k4YqMgq05e5WvXSBPCui0LkB1OIQLDMLsnLvZNmeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=//iN1lDeMPbtJsSR9lzHgiITnM5cyuxhyi1/SfKgEeM=;
 b=JVWPd5fZlZxY/xluxSiYTakaMs3MwSn2y1gyLU7/ts3UHmEx9BD8FJ/yMtV7Ld9n6HLJThWeYx5SW8a2H3vdyRXiJXpy8Qjc857KwvZdzdIs6YlOTk/EWMYvH4ntT1Y3pu9j804/5QmsxtsWWz5ngcdQbg+OgknqOamqjPr0Yo6CGYnPS7i9glujPY2YUG8Y8/2YLYbr0e0mfFLcjiJ+/ZS1n6hCiJgz+g9tJl0QuzBSGTcVopkyuOKbBXUr5JbzUVu2OMEpLFS3O5sJye+aoQMABnHkn2g/IXjqQEq1jvFvpMTUfDuEJeddhw2ns3YFRM5PF3VOYx/u1BTuaYlGig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by MW4PR11MB6737.namprd11.prod.outlook.com
 (2603:10b6:303:20d::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:43:44 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:43:44 +0000
Date: Thu, 10 Dec 2026 10:43:33 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH i-g-t] lib/igt_macros: Add dependency-free header and use
 it for ARRAY_SIZE
Message-ID: <aayyouk4bn6sgkxahxnr4terb3pwpjfrnqpfrivaycleyazjsz@56spunikryfq>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <aa178c51354145bff4084b0ed0bc918138764119.1796891287.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aa178c51354145bff4084b0ed0bc918138764119.1796891287.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: TL2P290CA0024.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::8)
 To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|MW4PR11MB6737:EE_
X-MS-Office365-Filtering-Correlation-Id: 296b4b2b-7b0a-4949-efb5-08df56aa7637
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: sr84S8pKIBljdeudnWEz/5/DdWxy1l1+U2PWlGSbYufBqYGiIMX/GM6g+IyO6f3b8f3wwbEjK/mZHu/RsaFmUrIdOxCh3a1p+7x9y7EDhRq5IP0zbhgNR7G2Mc8uHNk+4eA8vlgtXndqCKVlO3aXENuMijqvijvI0StG/BvzwYMWYAnIFXoFgGBDzqzyMp/nfGESouz6118O/7e1m4ieH5LTUywLFgmxupSMIpPP5Fed0n0Nd4pUhSSNiuLKFquXvzoYzN5EiH1VO8HyF/nOuZORBXWyQ7/2aZItqjJywaXRMSUY6rOvW0Ti/e+SjLYxBsb3oxNH1t/CD+dDFapAqUGIzD7fZbR/yq2vvGUelYuG5bLifkitqaOGCziSOq72CWckBOTwThxG5vUymC/vU4JbChmDMu2eVBZ9lhHYSIoTvF0snKY6F+NW9LPSZUoztvDIJcE7Xg8GyRfL6bb+qHUZvnF96CgwjSwGSwrhwUf0J97DE9o4g+XsQq5xw7kyb03frwRrJyMMgT3P2c1QtngDMh386wUzxKvjrB24a9V2BrU5nl8Kal81bawYqlt/AqqDV2FFXqqLAdqq4/phlAEsrturMwEdX8qzBszsZDlw43j0UjXSzPJsGbA36Dh46mNGZnYTV7QLVf36NrxEboiXvWD+XUOl9tNaAVnrTc0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFhnUFpYcExZbVJ5Z1J2UHRkaGFtZ2ZpSGkxUThZc3pOaU00THVZT2phOXdR?=
 =?utf-8?B?dGpyMGx3MnpIZHNveU5JMHNUd3NKNlYvV0hWTktEaklhWXZEZ3EzOFIzK2lw?=
 =?utf-8?B?MjdMVmVSZjAvd0liMkFEMUxlS3dMWmdhdFlNMVRaUktsdnJJa1JxV0Njc2Ew?=
 =?utf-8?B?NXc0d25qQmdUZlZhd0hSeTg1SFFjeG1QRUFDMzNOMnBYMXo3Y0VvSUVOeHR6?=
 =?utf-8?B?RkhPMytic0dKdkZZRjFHQ2FDa1gwaytlT1pRWjQ5Y09yaVI1c3RiOWxmenNx?=
 =?utf-8?B?bGJiY1Q2WGxUMDhaQjNVcUZwQWJKM0owUGovNTU0UHcxRkNqcnlkaUR5Qm40?=
 =?utf-8?B?dnF5dCtlbUJzVTFBUkg3NUhGdWlHZ3ZZWnJUblhKeHYxS1lUdWxILzM4RjE3?=
 =?utf-8?B?NTgrSEhNejJublN0QmNYdk1kVG5CNHJBTWtZUkFrSFRJRXZuUGZQYzFqUU5D?=
 =?utf-8?B?MkkzS2RFcVNBMU5nV2svcWRqMFpoZXNnYWhNaTR6T2IzZytXNGdpOEVSV3Fl?=
 =?utf-8?B?M1U3dGh0WTVlZjh4K213WHhmSEt0SzJGU2tiMUp2SE5MdXJjZXFWUC9VN2xq?=
 =?utf-8?B?SDBPRmsyOE5BR1VmMkwvWWU2TmlBd2RscVFMb095STNmR0tDQ1NEaWRZQ2h5?=
 =?utf-8?B?YUdiTlp4TlppclMxeE54SGNDU0Vydy9PWXduR1RIR1NnMnY3Qkx1Tm9abXMz?=
 =?utf-8?B?Q0hZeDhpa0hwRGIrNS9JWmlERWdQOWQ2RTNSTTM2NlVwenVOWXFSaHhkVVYv?=
 =?utf-8?B?YkpDVDBWNW1uamJTQXYvT2NwV2I5MVk2dURWODdYY0UrdVl1bWhYNDd5MnJw?=
 =?utf-8?B?MndFV1ZmTS8yWUVGdTBLamlJMUtsUEEvNFRUNnVRWEwxbk1SSjRDZXFnYTVZ?=
 =?utf-8?B?WDhueWQ2YVZiTUg4dXpHeXJBQm9JSGhGK3J2SytoU0ZLWUloS0w4ekx4Szhh?=
 =?utf-8?B?UHFRdC9ucnU0ZWJDVmdTUUptaHZKdlczM3l0NjhYdGU4R2ZJVUJLQkcxRlBl?=
 =?utf-8?B?NVRUd1o4Y05EZG9PSC9LQk95SkJweUFiZExkd1UwaStNamorN0lNN0s4anN5?=
 =?utf-8?B?MEcrclVIaEJDRTlld3lZSFFud0ZkNXNPYzVjbXJhczMwNmRpa2V3T2tPendK?=
 =?utf-8?B?amNoVHpiTHR1TXBUb2FZakZTUXhOUWk2anJMbVVialB2U2JTWTAxMDBXdFZD?=
 =?utf-8?B?MCtaRUtSWHMxTnNKUVRCZHMvR2dnT09oMDdyZGdyOUhGVzZlSUptQ1BZUi9o?=
 =?utf-8?B?TVlEZ3kyb1hXVXFxeWV1cm9hc0NaVGorWHJOV1YwaC9RdUVEVTFFL0RSc2Iy?=
 =?utf-8?B?T1p6TDRJeDNUbXUvbUJpNWgydHBVQ1RLb0NpRXZVZEFZUjlVNlE0RWY1WnEr?=
 =?utf-8?B?NDcyclR3bzB3M3pnVWJDZHNna3FFaUE5cERLN1lTRk1kcTk4ZXhMSjFHY3Q0?=
 =?utf-8?B?clozWXpQUTJyYy9uR0JGL1VkdnBiTTlGdUFUZUpVY2ZobVhKTjl6aDdsTlRl?=
 =?utf-8?B?U01sM2k2eTc0N1JqNFNIRy95M3FTaFZFelhodWhDdXBPY2lIaHRYbjFWdXNv?=
 =?utf-8?B?OVEvd0kvMmEyT0hFM3NZcXQydVNTTlZ1LzRWbVZ6YlZOZWhEYUNNRlJDZGhJ?=
 =?utf-8?B?dDhTcHoyaEh4b1lGN1FjQnpmVkJVK0JOUUtCMTY1NGJvTlhGK2doTDZLeWs2?=
 =?utf-8?B?NTkzUXJ2MHVORjJ3VlMzU3BvVlFaaHJ1NGhzVEs3YmxuMkFUaS9hVzltREc4?=
 =?utf-8?B?eGY5QUpXOS9yQmdhdE91aE5UdllhcFVkVFR6ckxRSWQyQjRkaVl0ZEVNQU5C?=
 =?utf-8?B?RGFaTmZnS3RqdjY2VU1rbXU4cUpSRkpTeE40dEo0VHRFMk55UlZSZWppTTc1?=
 =?utf-8?B?bi9OV1FNMTVBaU9CSkNsY2dvZVl0QTBxbHYrUmllR1EzOWIyeE95dHA0MXdT?=
 =?utf-8?B?M1Z5TDBBbFhIdHFXbVlYbU1jVlpRRVIydzhCdGZQc1NFRDgvdHFSYjd6a3pO?=
 =?utf-8?B?akZPT3IrNnBEeEczaFN4Rm56QytXYk1vS0NUL1hPZ3lDVEZQaVRCdUdFTWRP?=
 =?utf-8?B?Y0E1dzN0Z09nOUtCTUpqbkR6Nko2NFJabGErUFJMN0lnQVZGYmlFSHJ6L2JU?=
 =?utf-8?B?T2JHMy9hNUl1RGx2SjR4dEFyNS9JMmw3SnRhcFBvNUhFM0t2dVYvanVSM2tm?=
 =?utf-8?B?MmF0RTViUVQvc2JDOUtwait1NjkxZjg1UTNPNk1KR3dEODl0YWVvQ0M1eHBk?=
 =?utf-8?B?N0xyTTY5RW41aXZQY0VMU2JwL09GeVJWOTExQkRIa01ib0RUcXBVS05pZ1Fo?=
 =?utf-8?B?d1B6dCtzWitUdmZoYVhUMHQvclRzMWJTSFAwSU5ndDkvcEFaZ0ZtQzh0em5x?=
 =?utf-8?Q?WVLgqWzUaOeDtNCQ=3D?=
X-Exchange-RoutingPolicyChecked: QgBFb/Xx/Q6pETjl0tUEztBqKJhFm1uGBCAE2yQnVbXHxS66hu+NLW7BiJud5r1ZligDNQvoDkENWSBR2GoVTzle4cDydE5ssKgYIC6oudIlvMKMUzqZPIFH5dHENNLiEClLOAE+kOVPuVtYddpesibMZFvUQoo+zkqIOpONjpGJRlbEe1vPWHDI2vHfztvi7OCxCGb0yKVw6TLEp5sFT/GnapTKg4stJeHuZ4hljy833HhigdP68zi5sFL7moH0HA3pkmt0vPY8ZyvU93wfbvo/Sl1szPeMMclCGYSsEIPEX5EqBpDrdFPwobyg8BvbnNoFhF5JLkoddxt5pTLFog==
X-MS-Exchange-CrossTenant-Network-Message-Id: 296b4b2b-7b0a-4949-efb5-08df56aa7637
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:43:44.0291 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: diEqaEsin+FH4JwkI1ZJgklq5BEtrHWnCzl8baGYfLI7WQcLI2m+hmM5GDnnVefxTjjEtzuMJ75CpErYUZy+Z6hKyo2XjzBTj8qS8O2Tyjk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6737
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-10 at 09:31:33 +0100, Sebastian Brzezinka wrote:
> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
> Tools and small library objects that only need the macro have worked
> around this by defining their own copy.
> 
> Add lib/igt_macros.h as a home for pure preprocessor helpers. It has no
Something got cut at the end of this line.

> Move ARRAY_SIZE() there, keep drmtest.h including it so existing users
> are unaffected.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  lib/drmtest.h                        |  9 +--------
>  lib/i915/intel_decode.c              |  5 +----
>  lib/i915/perf.c                      |  3 +--
>  lib/i915/perf_data_reader.c          |  2 +-
>  lib/igt_drm_clients.c                |  5 +----
>  lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
>  lib/igt_map.c                        |  3 +--
>  lib/tests/igt_stats.c                |  3 +--
>  lib/xe/xe_oa_data_reader.c           |  2 +-
>  tests/amdgpu/amd_mem.c               |  5 +----
>  tools/cnl_compute_wrpll.c            |  3 +--
>  tools/gputop.c                       |  3 +--
>  tools/i915-perf/i915_perf_recorder.c |  2 +-
>  tools/intel_gpu_top.c                |  3 +--
>  tools/intel_reg_spec.h               |  6 ++----
>  tools/skl_compute_wrpll.c            |  2 +-
>  tools/skl_ddb_allocation.c           |  2 +-
>  17 files changed, 45 insertions(+), 41 deletions(-)
>  create mode 100644 lib/igt_macros.h
I noticed that there are files that use
"(sizeof(arr)/sizeof(arr[0]))" explicitly, without calling any
macro. Would those also be worth including in the cleanup?

The code below looks good to me.

> 
> diff --git a/lib/drmtest.h b/lib/drmtest.h
> index 012de9dee..6e556df45 100644
> --- a/lib/drmtest.h
> +++ b/lib/drmtest.h
> @@ -37,6 +37,7 @@
>  #include <xf86drm.h>
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  
>  int __get_drm_device_name(int fd, char *name, int name_size);
>  
> @@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
>  
>  unsigned int drm_get_chipset(int fd);
>  
> -/**
> - * ARRAY_SIZE:
> - * @arr: static array
> - *
> - * Macro to compute the size of the static array @arr.
> - */
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> -
>  /**
>   * ALIGN:
>   * @v: value to be aligned
> diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
> index 0b404ae53..5cb7f4fd4 100644
> --- a/lib/i915/intel_decode.c
> +++ b/lib/i915/intel_decode.c
> @@ -32,6 +32,7 @@
>  
>  #include "intel_chipset.h"
>  #include "intel_decode.h"
> +#include "igt_macros.h"
>  
>  /* Struct for tracking intel_decode state. */
>  struct intel_decode {
> @@ -84,10 +85,6 @@ static char saved_s2_set = 0, saved_s4_set = 0;
>  static uint32_t head_offset = 0xffffffff;	/* undefined */
>  static uint32_t tail_offset = 0xffffffff;	/* undefined */
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
> -#endif
> -
>  #define BUFFER_FAIL(_count, _len, _name) do {			\
>      fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
>  	    (_name), (_count), (_len));				\
> diff --git a/lib/i915/perf.c b/lib/i915/perf.c
> index 9eb1141d4..461501cc5 100644
> --- a/lib/i915/perf.c
> +++ b/lib/i915/perf.c
> @@ -68,8 +68,7 @@
>  #include "i915_perf_metrics_acmgt3.h"
>  #include "i915_perf_metrics_mtlgt2.h"
>  #include "i915_perf_metrics_mtlgt3.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#include "igt_macros.h"
>  
>  static int
>  perf_ioctl(int fd, unsigned long request, void *arg)
> diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
> index 2272ae2c6..eed7cf81b 100644
> --- a/lib/i915/perf_data_reader.c
> +++ b/lib/i915/perf_data_reader.c
> @@ -35,9 +35,9 @@
>  #include "intel_chipset.h"
>  #include "perf.h"
>  #include "perf_data_reader.h"
> +#include "igt_macros.h"
>  
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
> diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
> index 94e27f84b..5b7b9ba39 100644
> --- a/lib/igt_drm_clients.c
> +++ b/lib/igt_drm_clients.c
> @@ -19,10 +19,7 @@
>  
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> -#endif
> +#include "igt_macros.h"
>  
>  /**
>   * igt_drm_clients_init:
> diff --git a/lib/igt_macros.h b/lib/igt_macros.h
> new file mode 100644
> index 000000000..546fb8d9a
> --- /dev/null
> +++ b/lib/igt_macros.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef IGT_MACROS_H
> +#define IGT_MACROS_H
> +
> +/*
> + * Dependency-free helper macros.
> + *
> + * This header must stay free of any #include of other IGT or system headers
> + * so that tools and small library objects can use these helpers without
> + * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
> + * helpers belong here.
> + */
> +
> +/**
> + * ARRAY_SIZE:
> + * @arr: static array
> + *
> + * Macro to compute the number of elements of the static array @arr.
> + */
> +#ifndef ARRAY_SIZE
> +#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#endif
> +
> +#endif /* IGT_MACROS_H */
> diff --git a/lib/igt_map.c b/lib/igt_map.c
> index ffa1e6bea..c6cdbfce7 100644
> --- a/lib/igt_map.c
> +++ b/lib/igt_map.c
> @@ -36,8 +36,7 @@
>  #include <stdlib.h>
>  
>  #include "igt_map.h"
> -
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> +#include "igt_macros.h"
>  
>  /*
>   * From Knuth -- a good choice for hash/rehash values is p, p-2 where
> diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
> index f4c09e22f..bc3092030 100644
> --- a/lib/tests/igt_stats.c
> +++ b/lib/tests/igt_stats.c
> @@ -24,8 +24,7 @@
>  
>  #include "igt_core.h"
>  #include "igt_stats.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>  
>  static void push_fixture_1(igt_stats_t *stats)
>  {
> diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
> index b463f63c4..3dd5af80a 100644
> --- a/lib/xe/xe_oa_data_reader.c
> +++ b/lib/xe/xe_oa_data_reader.c
> @@ -18,9 +18,9 @@
>  #include "intel_chipset.h"
>  #include "xe_oa.h"
>  #include "xe_oa_data_reader.h"
> +#include "igt_macros.h"
>  
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
> diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
> index 310ddf1a2..9960a7006 100644
> --- a/tests/amdgpu/amd_mem.c
> +++ b/tests/amdgpu/amd_mem.c
> @@ -36,14 +36,11 @@
>  #include <sys/ptrace.h>
>  #include <sys/prctl.h>
>  #include <pthread.h>
> +#include "igt_macros.h"
>  
>  #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
>  #define DRM_GEM_MAP_SHIFT 20
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
> -#endif
> -
>  static void test_mmap_large(amdgpu_device_handle dev);
>  static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
>  static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
> diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
> index 9caf69f13..ba43dcc9a 100644
> --- a/tools/cnl_compute_wrpll.c
> +++ b/tools/cnl_compute_wrpll.c
> @@ -30,8 +30,7 @@
>  #include <stdlib.h>
>  #include <string.h>
>  #include <math.h>
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>  
>  static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
>  {
> diff --git a/tools/gputop.c b/tools/gputop.c
> index fb1ee0fcf..6c83ee6f6 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -30,6 +30,7 @@
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
>  #include "igt_profiling.h"
> +#include "igt_macros.h"
>  
>  enum utilization_type {
>  	UTILIZATION_TYPE_ENGINE_TIME,
> @@ -42,8 +43,6 @@ enum intel_driver_type {
>  	INTEL_DRIVER_UNKNOWN,
>  };
>  
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> -
>  static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
>  
>  #define ANSI_HEADER "\033[7m"
> diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_perf_recorder.c
> index 3f3692dc8..e8842c5b3 100644
> --- a/tools/i915-perf/i915_perf_recorder.c
> +++ b/tools/i915-perf/i915_perf_recorder.c
> @@ -50,9 +50,9 @@
>  #include "i915/perf_data.h"
>  
>  #include "i915_perf_recorder_commands.h"
> +#include "igt_macros.h"
>  
>  #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
>  #define MIN(a,b) ((a) < (b) ? (a) : (b))
>  
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 6155272eb..4b94de998 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -49,8 +49,7 @@
>  #include "igt_perf.h"
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>  
>  struct pmu_pair {
>  	uint64_t cur;
> diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
> index af396a294..b8c6d9e99 100644
> --- a/tools/intel_reg_spec.h
> +++ b/tools/intel_reg_spec.h
> @@ -24,6 +24,8 @@
>  #ifndef __INTEL_REG_SPEC_H__
>  #define __INTEL_REG_SPEC_H__
>  
> +#include "igt_macros.h"
> +
>  enum port_addr {
>  	/* Negative port numbers are not real sideband ports. */
>  	PORT_MMIO_32 = -127,
> @@ -77,10 +79,6 @@ struct reg {
>  	char *name;
>  };
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
> -#endif
> -
>  static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
>  {
>  	return realloc(ptr, nmemb * size);
> diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
> index 0e5965cf8..25b759515 100644
> --- a/tools/skl_compute_wrpll.c
> +++ b/tools/skl_compute_wrpll.c
> @@ -31,9 +31,9 @@
>  #include <string.h>
>  
>  #include "igt_stats.h"
> +#include "igt_macros.h"
>  
>  #define U64_MAX         ((uint64_t)~0ULL)
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
>  
>  #define WARN(cond, msg)	printf(msg)
>  
> diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
> index ff4c0aaff..c538d2f95 100644
> --- a/tools/skl_ddb_allocation.c
> +++ b/tools/skl_ddb_allocation.c
> @@ -26,6 +26,7 @@
>  #include <stdbool.h>
>  #include <stddef.h>
>  #include <string.h>
> +#include "igt_macros.h"
>  
>  /**
>   * container_of - cast a member of a structure out to the containing structure
> @@ -46,7 +47,6 @@
>  
>  #define I915_MAX_PIPES	3
>  #define I915_MAX_PLANES	3
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  #define for_each_pipe(p) for ((p) = 0; (p) < 3; (p)++)
>  #define for_each_plane(pipe, p) for ((p) = 0; (p) < 3; (p)++)
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
