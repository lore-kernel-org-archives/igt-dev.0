Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CDB606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KMi/e6W4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F5A810F417;
	Mon,  7 Dec 2026 15:40:08 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010000.outbound.protection.outlook.com [52.101.46.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E96D910F417
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:38:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z2bt+nv1hJzkXnJ0CPHRgbFYYQSyS87pPOwdL8FxywpdNLf8MYfXdtMnU8knSr3RK+chenwC0MwMxQAS836rlLBJ07UBgpLL4ESKH2qE7c0mUh3kmujIPiaszsEwk7lmKG0E7N5G7cYgQ67AHavbJZO00PSrWn0GEA6LyqV3G5eyKzJrsUdLZa4kZ5MyUGhFq6bI9WpF/XjaeCw6RItOyO7YJ5ydk6XgA0KruO8K1KAzfmauKGOf9S50iERFqWTsd1Uu9y8vykqb6U+4acOsKivDxZoVwa8bX9uHEzvHosRIKsnwfpw6MLBXTylXUspFs9Go4LbvAahBia0hIlIN1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9Db7HHZLA75B61TVjwCON/noLbQdtd2DFGVWVYxdnM=;
 b=pL78Yd2raOtu1H3mAAcscj8j8492ZObYeDLKO3VxjDOmTM1HOQmWnX/cilFoTF5nT3VT+haQvOJM6IvPyRULhzrArMFQ0LdUqBpUgIrSJFotTTS4oo7epaP3mpxgK3UJ4jmvtHkLPjLtedbxm63YlYpUEgmhqxBF9zMvlNe2l7qL8TGb5vnDe+dnj0vI63ITGQ/3b6y4Orbt9XP4UtWJAcasT3YHUPyQ9h/SEgGY2Cv9/PyNEa6kRPorw7nu2xyfazFMEMU+WcLhnIhG8RY3h0oR0A8NZEYYgHmePsKqbmrJ3lhQ8wMVTjMfqEgct3VnUgETIOHiEqiXQHECChiUyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F9Db7HHZLA75B61TVjwCON/noLbQdtd2DFGVWVYxdnM=;
 b=KMi/e6W4mlkEHefeP5jy/5S3nnJQ1fB5xKgf/x4/a3hptVktAa+DGIR5IphSKUQi92sG0TrcMHx6d548SnhRUp1yMLeWbEYQgqLp2oQlLRONnep92x9MEDlFW3JhfRsaipu4PnKrQwDmpqgZ3GFKEm+ph3lMA2DjprdZ3X4btpU=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by PH0PR12MB8174.namprd12.prod.outlook.com
 (2603:10b6:510:298::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:38:16 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:38:13 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
Thread-Topic: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
Thread-Index: AQHdYv3se/nw0Spl4UqRUUdQ1Hcn0LdR9nQQgAAEWgCAAAD1rg==
Date: Mon, 7 Dec 2026 15:38:13 +0000
Message-ID: <CHAPR12MB9992470CB36608E6D487C62802EF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-10-tvrtko.ursulin@igalia.com>
 <CHAPR12MB9992477F53434773613014595FEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
 <654f2125-06b5-49bf-8522-bcbe38e04eb3@igalia.com>
In-Reply-To: <654f2125-06b5-49bf-8522-bcbe38e04eb3@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:38:13.039Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|PH0PR12MB8174:EE_
x-ms-office365-filtering-correlation-id: 9b822f2b-d971-4d67-18d9-08df54781aef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info: aX1dq/Jt6cw7tBqXwtjQxLsrHrXu9pwweDID1rV6fWqYfLQsdLeE6r0uULd0aIZ0rgnqO1DU2p0LN26Fz094IL5E8zSz19LFDgWUEcFiTj/fAEjyUtwxEEwbS6dkS29zSCOHJfMO+ki8ILtWX63RQvJvOmXRPBviW49PzV4VCRIQCQ92tfeHVDrJfo6RfedqnMqhLHOZ03l/y1/n+Hds2YbozIun/gD5CFa7ej+pJPDr18/W59o/nIV1805wWmVLgI+uYK7u20WWF0IBnzufAwLMUCJayk8a1KS13VN0EHSWs69J2N33OrD1W6sMhWrSjdTDUSSp2LhJ8QJADaJVPYa3pRwa+n6R51vukP2Tz/nIuGGcY6hGA8TCNooY4XODOqv9zSbLtb7sM9AjnlxqLCK+6XD1vbpaWGHzSjBsjOcWW2dDSBsi6qDq8lRWUaN6nr+HI/L7uszJdqwUClB3xEGa5l7oi+cg9J3lgj9GyU8doaxzQKCL7UtiiBBJbJKauoqQAh2PbHq+cLfOAjc68HfnOBXFVr2+8zU7S91VT1DiXakAKstEdNJHVvbBTB5wFyMjC/sfUAZ4Fs0iBBADs6ODCo7Kqln+iRXdqe8KM8obVGiHunIwyZL7fEAgFGlInnbJ51VEQc+YmV2C9KDZ0j+lRAA7HvfAvhlJZirPJXNXIGKpEpaYq7N1aXIyHE6g5yFx6yYMM689dhkjGA9jOa/RlCsQi+OEB8kLyh9bHQk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5MbnoTrudMK+y0As5ei7d9px6Zh/wL0jOExl9qjw+TwUwdr/QLwTdQVtfgGN?=
 =?us-ascii?Q?VxGA4/4p1bMAT1MjH4wx4xwO9vO2ohSV5FdkeolCWw9d8Gd9JK3LRvnO9Tg4?=
 =?us-ascii?Q?I1i9YgP38S4pJaepxuGCQutje5ZUyuuRC53WtTBCu15fNTmjEw9KKAF+b9OM?=
 =?us-ascii?Q?9kH2amgpRsVg5Og3leDeAb5JpYIF/qTh521L+hO3BvnbWwQ4q+NdB3Y5gUad?=
 =?us-ascii?Q?xXPqenebCnDHa6WJvLkvU2cEOsOI49Dy6CCHSVc6AaK2VpGn5HkD2a9T0eNi?=
 =?us-ascii?Q?qATew+FvKLE3oOiiYJGxsDuO//3Nzanxo4A9yiqFwkqm3ClyAQqXjUomZuP0?=
 =?us-ascii?Q?k7z8bvzlCokjNc6f/8cdRDf1nwXFR7zl/xqP5frCmqznXDBgATfKBi/h3h1Z?=
 =?us-ascii?Q?l96Xy9G8DYOfYTsSOhGz5L5xlv9zOa8Xq5BQF4OBRhQlXCat+q88BBAMPPjz?=
 =?us-ascii?Q?KT2TBqXuxLmOTNvJ6YmPH9YPucN36eNbObKpdPiToiXtznNa8GufUBb0XEHj?=
 =?us-ascii?Q?Ty4QBfJ7UgV9iWxxypWKFdrbNoXTwJfZ5SgmR70NJCmOTI62zAdEQ5/KRVPH?=
 =?us-ascii?Q?zg//EBu8FitoO/As4zQPJAtDvc60v4eevU1cBtoOg2y22TxxP7oBIu4GKOUe?=
 =?us-ascii?Q?o4hhvJxETm0gKKEWYqcZ6UCL4/Fgg9AAZBiDJ1GRNmVtiJvpNSyRyOfJ3bjt?=
 =?us-ascii?Q?8qsLvWyDMH59NcIBjgEvT8WrIWGmgCC6bjkhQOBdf9cy+FziOjWZtUD6LBgO?=
 =?us-ascii?Q?yhJTnGe5ma3ZtrNH7FWeuaZxalBDc6+z/N/QbMjloQNrFaENGrIqLacPQ31j?=
 =?us-ascii?Q?jqSGg4rySo0lHoLttAV3fGbcNoHYm5DSKQQcjwlAQdSW6Doc09XlaI0820sK?=
 =?us-ascii?Q?FkPL367J0YwAwXdJc3zYOd8M5vmDxJPaJz/33n3ubmVmDYL/+NTaCNDTfbVu?=
 =?us-ascii?Q?IruEJM+deKlWNrFvoTxFi8pvlqd4cuxeiMBuwr4x+pg4bwcVQ/Y+4vuoj2bk?=
 =?us-ascii?Q?TgJnQyY23yYqiFIFD6oZP7x8raGIDq90xzg1Yfpr7w+H7WQwaMgL7Cbm+8ki?=
 =?us-ascii?Q?S92Yv0lU5v+tC+C03UVGbrTq4E1Wa6JUgjIKjSBj4NnTLxzLdMjOku7nMlT8?=
 =?us-ascii?Q?ksXckUAtzBFry78kAqooEjVT9/amS2v75scvgZGz161PwbekAPhYB9CNNQUS?=
 =?us-ascii?Q?iRw9WLfbXq/Qe1LNlNUS02ujcGTwa0GbdpE7ETSH/ofvTljgMEg/zD8VKrfl?=
 =?us-ascii?Q?swJOWw0O01MRSThso8BdGHQElOO1u6IF6Ggi6tJ2yR84CjBF0S4nMYkmpI8d?=
 =?us-ascii?Q?A6ZbqDgxc14+qVCqPdw2N6S0cAVCpAIUlEa7X6nkY9B25NuUwO8xpwvwMArH?=
 =?us-ascii?Q?hxHEgvBnoMaxMT4QcfKMvPWkV7G7Ohx8WfcSEfMEBcifCsGbDSsuACDXxjdY?=
 =?us-ascii?Q?Npq8g3h7U5iVIQL4cTh4xfxUVeifxA5u2wBQSPWt7IIUq2b8BS44cnDUmkuB?=
 =?us-ascii?Q?qpJX2k0ck2acoXoc1f1K1owps6edJhBkWnyVYaAwRPhrgngp+8f2KC5cWmYC?=
 =?us-ascii?Q?lnaQpprqXFHmE989G+aQb6HlGVzTillJmLA0a3RHYLucJy/e926HxHInbZ6m?=
 =?us-ascii?Q?zkDbHx7M089v5XuVqZBNDMSw7cCARMOwVLZbSgpgI327KXCusP1tBg4scwR6?=
 =?us-ascii?Q?3oVIndNQmKixln0yd+LU2k7E/Id0OKaYDZBrAs8NDwahlww1?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b822f2b-d971-4d67-18d9-08df54781aef
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:38:13.3840 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Gsk2wB9tyYyt3z4SCcGVvasTcjJo2SXcC2IMk7KYTvYAOMrQqs0dlMo1QIqeZo/5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8174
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

>static const unsigned int busy_client_timeout =3D 10;
>
>static void busy_client(..)
>{
I usually use a define but this is a nitpick either way

Any option, including how is was originally, is fine.

David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, December 7, 2026 10:34 AM
To: Francis, David; igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test


On 07/12/2026 15:18, Francis, David wrote:
>> +       const unsigned int timeout =3D 10;
> Could this be moved to a define outside the function
> for better visibility?

It could but it only applies to that one test so I don't see the
attractiveness.

static const unsigned int busy_client_timeout =3D 10;

static void busy_client(..)
{

Like this okay for you?

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, October 23, 2026 10:50 AM
> To: igt-dev@lists.freedesktop.org
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
>
> Add a test which checks whether a client which is constantly submitting
> no-op jobs can be checkpointed and restored undisturbed.
>
> Contrary to previous tests it requires the checkpointing to be started
> within a ten second window from executing the test.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   tests/amdgpu/amd_criu.c | 57 +++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 57 insertions(+)
>
> diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
> index 5596b7dac4fa..490661dd4f22 100644
> --- a/tests/amdgpu/amd_criu.c
> +++ b/tests/amdgpu/amd_criu.c
> @@ -220,6 +220,59 @@ static void context_rename(amdgpu_device_handle dev)
>          igt_assert_eq(ret, 0);
>   }
>
> +static void busy_client(amdgpu_device_handle dev)
> +{
> +       struct amdgpu_cs_fence fence_status =3D {
> +               .ip_type =3D AMDGPU_HW_IP_DMA,
> +       };
> +       struct amdgpu_cs_ib_info ib =3D {};
> +       struct amdgpu_cs_request cs =3D {};
> +       const unsigned int timeout =3D 10;
> +       amdgpu_context_handle context;
> +       amdgpu_bo_handle ib_handle;
> +       amdgpu_va_handle va_handle;
> +       uint32_t *ib_cpu, expired;
> +       uint64_t ib_mc;
> +       int ret;
> +
> +       ret =3D amdgpu_cs_ctx_create(dev, &context);
> +       igt_assert_eq(ret, 0);
> +       fence_status.context =3D context;
> +
> +       ret =3D amdgpu_bo_alloc_and_map(dev, 4096, 4096,
> +                                     AMDGPU_GEM_DOMAIN_GTT,
> +                                     AMDGPU_GEM_CREATE_VM_ALWAYS_VALID,
> +                                     &ib_handle, (void **)&ib_cpu,
> +                                     &ib_mc, &va_handle);
> +       igt_assert_eq(ret, 0);
> +
> +       *ib_cpu =3D SDMA_NOP;
> +
> +       ib.ib_mc_address =3D ib_mc;
> +       ib.size =3D 1;
> +
> +       cs.ip_type =3D AMDGPU_HW_IP_DMA;
> +       cs.number_of_ibs =3D 1;
> +       cs.ibs =3D &ib;
> +
> +       igt_info("Start checkpointing within %u seconds...\n", timeout);
> +       igt_until_timeout(timeout) {
> +               ret =3D amdgpu_cs_submit(context, 0, &cs, 1);
> +               igt_assert_eq(ret, 0);
> +               fence_status.fence =3D cs.seq_no;
> +       }
> +
> +       ret =3D amdgpu_cs_query_fence_status(&fence_status,
> +                                          AMDGPU_TIMEOUT_INFINITE, 0,
> +                                          &expired);
> +       igt_assert_eq(ret, 0);
> +       igt_assert_eq(expired, 1);
> +
> +       ret =3D amdgpu_cs_ctx_free(context);
> +       igt_assert_eq(ret, 0);
> +
> +       amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096);
> +}
>
>   int igt_main()
>   {
> @@ -284,6 +337,10 @@ int igt_main()
>          igt_subtest("context-rename")
>                  context_rename(dev);
>
> +       igt_describe("Busy client test");
> +       igt_subtest("busy-client")
> +               busy_client(dev);
> +
>          igt_fixture() {
>                  amdgpu_device_deinitialize(dev);
>                  drm_close_driver(fd);
> --
> 2.56.0
>

