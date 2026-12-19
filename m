Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6325A606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blHF+x/W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C98A10E797;
	Sat, 19 Dec 2026 13:57:04 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2798310E79D
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 13:52:49 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95041ca2e02so408278785a.0
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797688368; x=1798293168;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=whXqsQPQd2zd6WhlhKCFyiUxSGg/SHDC9fyd1hWjJFI=;
 b=blHF+x/WZZLJaTrrsDSIOneLsm1gxEO9P9RMrTjStHsywt+nqe6XpAc08IWDoLRUzD
 Y7pNXFBljOTWCt/+U0CDjrbSnE5nB/+iJ5ZxogdT9ySsS/IGtJP9OvYaKJEmjP5qezgZ
 lIJllp+dpADOdtY/2PyEelb5OwZd0Ww0iYUMQIANyIcJGiQnH/ntANnNZeoBwy+tEFUM
 pjhf4athJjrMXsmvotn2n14Xu74Q7RBtkVbr2dD1xDFx/zMnpMG3TR2EbB1aCjBKw63m
 jUtw1/8d1JDd0nWp72BrBiqwO2CSexmx/F9beZPsHwQLd+ADqkttraiIqgXxZbxyvvs1
 zQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688368; x=1798293168;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=whXqsQPQd2zd6WhlhKCFyiUxSGg/SHDC9fyd1hWjJFI=;
 b=bDAd4vRbdo7GxrIt6FLKNIqAx7F9xN9rotycW3ypj9iMs2twFhWRBqhJaYqaJP7yeR
 N4sRS3Q2wHlfeDQ3sI4u6cEzz4Hj/vY02LnFDz0IHTgT42lBNFY4OHrCJIVnnDIheptU
 +vCz3OM8vvoDfKl1NJhJU0VxLmZJZPQEEj33wlRAdqie+7aWxwo5Onbj5HyXQGoGgcha
 37SMV0PyTRzElOk2UQKd8u+3ElmW3SI4e10Z9rgm2rIEVA427q/LM9jbuyOotRsy7nqk
 kPPETMGgDx6DuG/r7xPphxYwvO4oL8uOXl1aG25pkUYb0kdh+9vGN3qg8Tnx850k6bnE
 Vm/w==
X-Forwarded-Encrypted: i=1;
 AL+hErEVLBoIJ2CEv0Sf+FRJs5klwmo5SjsMpr8WjpU2m2oYIBWKuDJ4LGHs5a+sWuYEbDJcPv/90b72@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGrrRKAa9nF1Pr3C1yo3FxLJb/rDXWqxNz+o4CZWJhlkI95BrmR
 YF1GZHPQLTR6fWWJ8N1xSR8MBSy6sYusIt4UBI1qTKjsoab/u8dzzXVY7TWmN5waR+8+GjhgMfk
 kYrxVuM/DS6SBHADZywawTw==
X-Received: from qkpv1.prod.google.com ([2002:a05:620a:4401:b0:93f:2f37:2e4b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:290e:b0:94c:94f1:8425 with SMTP id
 af79cd13be357-951de582f70mr304915085a.55.1797688367889; 
 Sat, 19 Dec 2026 05:52:47 -0800 (PST)
Date: Sat, 19 Dec 2026 08:52:47 -0500
In-Reply-To: <20260731-b4-unigraf-hdcp-v1-4-495df88ebbbd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260731-b4-unigraf-hdcp-v1-0-495df88ebbbd@google.com>
 <20260731-b4-unigraf-hdcp-v1-4-495df88ebbbd@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219135247.1626278-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 4/4] tests/kms_content_protection: Add test to
 ensure HDCP is properly detected by the DUT
From: Mark Yacoub <markyacoub@google.com>
To: louis.chauvet@bootlin.com, igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, thomas.petazzoni@bootlin.com, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Jul 31, 2026 at 08:21:57PM +0200, Louis Chauvet wrote:
> Add a tests that ensure that the DUT properly detect an HDCP 2.2 sink.

Nit: "Add a test that ensures that the DUT properly detects an HDCP 2.2 sink."

I agree with Kamil's points on conditional compilation breaking
`igt_doc.py --check-testlist`, subtest naming, and the missing blank line after
`#endif`. A few additional things I hit while testing this:

> +#include <xf86drmMode.h>

Nit: this header is already pulled in via `igt.h` and `unigraf.h`, so we can
drop it.

> - *
> + * @detection:      content type 1 that can be handled only through HDCP2.2.
>   */

`@detection` has the description copy-pasted from `@type1` inside the
`SUBTEST: %s` block. Moving it to its own `SUBTEST:` doc block with an accurate
description (and keeping the subtest compiled unconditionally with an `igt_skip`
when `!HAVE_UNIGRAF`) will fix `igt_doc` and the generated test docs.

> +#if HAVE_UNIGRAF
> +	igt_describe("Check if the HDCP connection is properly detected by the driver");
> +	igt_subtest("detection") {
> +		drmModeConnectorPtr connector;
> +		igt_output_t *output;
> +
> +		unigraf_require_device(data.drm_fd);
> +		connector = unigraf_get_connector(data.drm_fd);
> +		output = igt_output_from_connector(&data.display, connector);
> +		igt_assert(output);
> +
> +		unigraf_disable_hdcp();
> +		igt_assert(!sink_hdcp2_capable(output));
> +		unigraf_enable_hdcp();
> +		sleep(igt_default_display_detect_timeout());
> +		igt_assert(sink_hdcp2_capable(output));
> +	}
> +#endif

- Prefer `#ifdef HAVE_UNIGRAF` to match the rest of this file.
- `connector` from `unigraf_get_connector()` is never freed with
  `drmModeFreeConnector(connector)`. Also checking `connector` before calling
  `igt_output_from_connector()` avoids hitting an internal assert if `Connector=`
  in `.igtrc` doesn't match.
- Calling `unigraf_require_device()` inside the subtest runs after
  `igt_display_require()` in the global fixture; if Unigraf wasn't already open
  before `igt_display_require()`, `data.display` may not have that connector.
- Testing `!sink_hdcp2_capable(output)` first with no wait can pass even when
  debugfs capability reading isn't working (for example if the connector
  returns `-ENODEV` or an empty capability string). Checking the positive case
  first (`unigraf_enable_hdcp()` then `igt_wait(sink_hdcp2_capable(output), ...)`),
  then disabling, waiting, and checking `!sink_hdcp2_capable(output)`, proves
  both transitions. Note also that the kernel may need an HPD pulse to re-read
  DPCD RxCaps after toggling sink capability, and restoring HDCP state at the
  end avoids affecting any later subtest.
