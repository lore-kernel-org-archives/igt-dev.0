Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AEF606A335
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L37FknZH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70FC310E08A;
	Wed, 30 Dec 2026 10:01:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB42310E08A
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798624841; x=1830160841;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=xPxPAiXfHFtilKcJJCyRTwEE2io5Ob6jKTGzt2aJoms=;
 b=L37FknZHjOaLbooI8W0uuyWW1mMmNP0NaOdY+QXjYl1tio6uzd7XFP4u
 bOOkgj+rV1nm06hVTY6ctA1vU1JUM63R4qmdD3Yd0V5RxvOG5FmkjqXVv
 kFOoY39NjWs2uZD2XbAd3ZTIakn0ted5qCuTapSlT/+Qd6hvotQJmPpj1
 oEhzCUOErlZMpmdztR2ItDpRfXs9Il8PpCIx8yk8MZpXs++WT21dc0xCu
 i3ZqjEGyR+/auh1H+n1AAkFNSppYO2PAWMcMB+gq19SnjWcfinoKaOqQ4
 rZ0hJzhaZPTUXm1QPCT/SgB1oeUT6M09QL8sot+5itshcyK9gPWom72xz g==;
X-CSE-ConnectionGUID: JErDPffCTjeXFZ0SQRoapw==
X-CSE-MsgGUID: fyPisZ8TQs6jhpmLdHWiaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7496961"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7496961"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:00:41 -0800
X-CSE-ConnectionGUID: s0suV/8KRU+/0jorrhVYfw==
X-CSE-MsgGUID: MPSUN6DNTXKerRjo6ccHTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="18480474"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.68])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:00:41 -0800
Date: Wed, 30 Dec 2026 11:00:38 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Jan Maslak <jan.maslak@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 4/7] lib/intel/genxml: Fix decoder length handling
 and per-gen dispatch
Message-ID: <mgmptigx7dsianqerj6uueyezyak623d2hdg5cv6et5pypxnzi@7wrqggckubzy>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
 <20261221125514.3986729-5-jan.maslak@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221125514.3986729-5-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 01:55:10PM +0100, Jan Maslak wrote:
> Fix several batch-decode issues:
> - Use each instruction's real DW0 length mask instead of 0xff.
> - Clamp trailing and 64-bit reads to the remaining batch length.
> - Decode 32-bit address fields without reading the next dword.
> - Stop falling back to older gen tables on modelled platforms so
>   wrong-gen packets are not silently mis-decoded (keep Gen9 fallback
>   for Gen10, which has no XML).
> 
> Signed-off-by: Jan Maslak <jan.maslak@intel.com>
> ---
>  lib/intel/genxml/gen_decode_header.py | 71 ++++++++++++++++---------
>  lib/intel/genxml/igt_genxml_decode.h  | 76 ++++++++++-----------------
>  lib/intel/genxml/util.py              | 13 +++++
>  3 files changed, 88 insertions(+), 72 deletions(-)
> 
> diff --git a/lib/intel/genxml/gen_decode_header.py b/lib/intel/genxml/gen_decode_header.py
> index 93f2e21681..415edaa8a9 100644
> --- a/lib/intel/genxml/gen_decode_header.py
> +++ b/lib/intel/genxml/gen_decode_header.py
> @@ -16,7 +16,7 @@ Usage:
>  import argparse
>  import intel_genxml
>  import sys
> -from util import safe_name
> +from util import get_length_field, is_length_field, safe_name
>  
>  license = """/* SPDX-License-Identifier: MIT */
>  /*
> @@ -52,7 +52,10 @@ def compute_opcode_key(instruction):
>      """
>      key = 0
>      mask = 0
> -    variable_length = get_length(instruction) is None
> +    variable_length = get_length(instruction) is None or any(
> +        c.tag == 'group' and int(c.attrib.get('count', '1')) == 0
> +        for c in instruction
> +    )
>      for field in instruction:
>          if field.tag != 'field':
>              continue
> @@ -61,7 +64,7 @@ def compute_opcode_key(instruction):
>          default = field.attrib.get('default')
>          if default is None:
>              continue
> -        if variable_length and field.attrib.get('name') == 'DWord Length':
> +        if variable_length and is_length_field(field):
>              continue
>          start_bit, end_bit, field_mask_val = field_mask(field.attrib['bits'])
>          key |= (int(default, 0) & field_mask_val) << start_bit
> @@ -209,9 +212,11 @@ class DecodeGenerator:
>          opcode_key, opcode_mask = compute_opcode_key(instruction)
>          length = get_length(instruction)
>          bias = get_length_bias(instruction)
> +        length_field = get_length_field(instruction)
>          fields_by_dw, variable_groups = self.collect_fields(instruction)
>          self.instructions.append((prefixed, opcode_key, opcode_mask, length,
> -                                  bias, fields_by_dw, variable_groups))
> +                                  bias, length_field, fields_by_dw,
> +                                  variable_groups))
>  
>      def emit_header(self):
>          guard = 'GFX%s_%s_DECODE_H' % (self.gen, self.platform.upper())
> @@ -227,13 +232,22 @@ class DecodeGenerator:
>          guard = 'GFX%s_%s_DECODE_H' % (self.gen, self.platform.upper())
>          print('#endif /* %s */' % guard)
>  
> -    def emit_decode_function(self, prefixed, opcode_key, opcode_mask, length, bias,
> -                             fields_by_dw, variable_groups):
> +    def emit_decode_function(self, prefixed, opcode_key, opcode_mask, length,
> +                             bias, length_field, fields_by_dw,
> +                             variable_groups):
>          print('static inline unsigned')
>          print('%s_decode(FILE *fp, uint32_t base, const uint32_t *dw, unsigned remaining)' % prefixed)
>          print('{')
>  
> -        if length is not None:
> +        if length is not None and not variable_groups:
> +            print('   unsigned len = %s;' % length)
> +        elif length_field is not None:
> +            lshift, lmask = length_field
> +            if lshift:
> +                print('   unsigned len = ((dw[0] >> %d) & 0x%x) + %d;' % (lshift, lmask, bias))
> +            else:
> +                print('   unsigned len = (dw[0] & 0x%x) + %d;' % (lmask, bias))
> +        elif length is not None:
>              print('   unsigned len = %s;' % length)
>          else:
>              print('   unsigned len = (dw[0] & 0xff) + %d;' % bias)
> @@ -291,7 +305,7 @@ class DecodeGenerator:
>              total = None
>  
>          if total is not None and total > max_dw + 1:
> -            print('   for (unsigned i = %d; i < %d; i++)' % (max_dw + 1, total))
> +            print('   for (unsigned i = %d; i < len; i++)' % (max_dw + 1,))
>              print('      fprintf(fp, "[0x%04x] 0x%08x\\n", base + i * 4, dw[i]);')
>          elif total is None:
>              print('   for (unsigned i = %d; i < len; i++)' % (max_dw + 1,))
> @@ -341,15 +355,20 @@ class DecodeGenerator:
>              elif ftype == 'address':
>                  # Mask off the low reserved bits using the actual field
>                  # start position from the XML, not a hardcoded 12.
> +                if end < 32:
> +                    raw_expr = '(uint64_t)dw[%d]' % dw_idx
> +                else:
> +                    hi_expr = '(%d < len ? (uint64_t)dw[%d] : 0ULL)' % (dw_idx + 1, dw_idx + 1)
> +                    raw_expr = '((uint64_t)dw[%d] | (%s << 32))' % (dw_idx, hi_expr)
>                  if start > 0:
>                      addr_mask = (1 << start) - 1

I noticed in xe2.xml, PIPE_CONTROL - Address is on bits [47:2].
addr_mask doesn't handle 'end' here so upper bits are not masked.
Not a big deal as I don't see [63:48] bits used, but I would fix
this to not being surprised we use incorrect address.

--
Zbigniew

>                      print('   fprintf(fp, "%s.%s = 0x%%lx", '
> -                          '(unsigned long)(((uint64_t)dw[%d] | ((uint64_t)dw[%d] << 32)) & ~0x%xUL));' %
> -                          (sep, name, dw_idx, dw_idx + 1, addr_mask))
> +                          '(unsigned long)(%s & ~0x%xUL));' %
> +                          (sep, name, raw_expr, addr_mask))
>                  else:
>                      print('   fprintf(fp, "%s.%s = 0x%%lx", '
> -                          '(unsigned long)((uint64_t)dw[%d] | ((uint64_t)dw[%d] << 32)));' %
> -                          (sep, name, dw_idx, dw_idx + 1))
> +                          '(unsigned long)%s);' %
> +                          (sep, name, raw_expr))
>              elif ftype == 'float':
>                  print('   { union { uint32_t u; float f; } _fv = { .u = dw[%d] };' % dw_idx)
>                  print('     fprintf(fp, "%s.%s = %%f", _fv.f); }' % (sep, name))
> @@ -357,9 +376,10 @@ class DecodeGenerator:
>                  # Enum or field with named values - show symbolic name + raw number
>                  self._emit_enum_decode(extract, values, sep, name)
>              elif width > 32:
> +                hi_expr = '(%d < len ? (uint64_t)dw[%d] : 0ULL)' % (dw_idx + 1, dw_idx + 1)
>                  print('   fprintf(fp, "%s.%s = 0x%%lx", '
> -                      '(unsigned long)((uint64_t)(dw[%d] >> %d) | ((uint64_t)dw[%d] << %d)));' %
> -                      (sep, name, dw_idx, start, dw_idx + 1, 32 - start))
> +                      '(unsigned long)((uint64_t)(dw[%d] >> %d) | (%s << %d)));' %
> +                      (sep, name, dw_idx, start, hi_expr, 32 - start))
>              else:
>                  print('   fprintf(fp, "%s.%s = %%u", %s);' %
>                        (sep, name, extract))
> @@ -403,27 +423,30 @@ class DecodeGenerator:
>                      print('         fprintf(fp, "%s.%s = %%s", %s ? "true" : "false");' %
>                            (sep, name, extract))
>                  elif ftype == 'address':
> +                    if end < 32:
> +                        raw_expr = '(uint64_t)dw[elem_dw + %d]' % rel_dw
> +                    else:
> +                        hi_expr = '(elem_dw + %d < len ? (uint64_t)dw[elem_dw + %d] : 0ULL)' % (rel_dw + 1, rel_dw + 1)
> +                        raw_expr = '((uint64_t)dw[elem_dw + %d] | (%s << 32))' % (rel_dw, hi_expr)
>                      if start > 0:
>                          addr_mask = (1 << start) - 1
>                          print('         fprintf(fp, "%s.%s = 0x%%lx", '
> -                              '(unsigned long)(((uint64_t)dw[elem_dw + %d] | '
> -                              '((uint64_t)dw[elem_dw + %d] << 32)) & ~0x%xUL));' %
> -                              (sep, name, rel_dw, rel_dw + 1, addr_mask))
> +                              '(unsigned long)(%s & ~0x%xUL));' %
> +                              (sep, name, raw_expr, addr_mask))
>                      else:
>                          print('         fprintf(fp, "%s.%s = 0x%%lx", '
> -                              '(unsigned long)((uint64_t)dw[elem_dw + %d] | '
> -                              '((uint64_t)dw[elem_dw + %d] << 32)));' %
> -                              (sep, name, rel_dw, rel_dw + 1))
> +                              '(unsigned long)%s);' %
> +                              (sep, name, raw_expr))
>                  elif ftype == 'float':
>                      print('         { union { uint32_t u; float f; } _fv = { .u = dw[elem_dw + %d] };' % rel_dw)
>                      print('           fprintf(fp, "%s.%s = %%f", _fv.f); }' % (sep, name))
>                  elif values:
>                      self._emit_enum_decode(extract, values, sep, name, indent='         ')
>                  elif width > 32:
> +                    hi_expr = '(elem_dw + %d < len ? (uint64_t)dw[elem_dw + %d] : 0ULL)' % (rel_dw + 1, rel_dw + 1)
>                      print('         fprintf(fp, "%s.%s = 0x%%lx", '
> -                          '(unsigned long)((uint64_t)(dw[elem_dw + %d] >> %d) | '
> -                          '((uint64_t)dw[elem_dw + %d] << %d)));' %
> -                          (sep, name, rel_dw, start, rel_dw + 1, 32 - start))
> +                          '(unsigned long)((uint64_t)(dw[elem_dw + %d] >> %d) | (%s << %d)));' %
> +                          (sep, name, rel_dw, start, hi_expr, 32 - start))
>                  else:
>                      print('         fprintf(fp, "%s.%s = %%u", %s);' %
>                            (sep, name, extract))
> @@ -455,7 +478,7 @@ class DecodeGenerator:
>          # are tried first (e.g. 3DPRIMITIVE_EXTENDED before 3DPRIMITIVE).
>          entries = []
>          seen = set()
> -        for prefixed, opcode_key, opcode_mask, length, bias, fields_by_dw, variable_groups in self.instructions:
> +        for prefixed, opcode_key, opcode_mask, length, bias, length_field, fields_by_dw, variable_groups in self.instructions:
>              if opcode_key == 0 or (opcode_key, opcode_mask) in seen:
>                  continue
>              seen.add((opcode_key, opcode_mask))
> diff --git a/lib/intel/genxml/igt_genxml_decode.h b/lib/intel/genxml/igt_genxml_decode.h
> index f56f6635d0..a002b91d37 100644
> --- a/lib/intel/genxml/igt_genxml_decode.h
> +++ b/lib/intel/genxml/igt_genxml_decode.h
> @@ -34,55 +34,35 @@ static inline unsigned
>  igt_genxml_decode_command(FILE *fp, uint32_t devid, uint32_t offset,
>  			  const uint32_t *dw, unsigned remaining)
>  {
> -	unsigned gen = intel_gen(devid);
> -	unsigned len = 0;
> -
> -#define TRY_DECODE(fn) \
> -	do { \
> -		if (!len) \
> -			len = fn(fp, offset, dw, remaining); \
> -	} while (0)
> -
> -	if (gen >= 35) {
> -		TRY_DECODE(gfx35_decode_command);
> -		TRY_DECODE(gfx30_decode_command);
> -		TRY_DECODE(gfx20_decode_command);
> -		TRY_DECODE(gfx125_decode_command);
> -		TRY_DECODE(gfx12_decode_command);
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else if (gen >= 30) {
> -		TRY_DECODE(gfx30_decode_command);
> -		TRY_DECODE(gfx20_decode_command);
> -		TRY_DECODE(gfx125_decode_command);
> -		TRY_DECODE(gfx12_decode_command);
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else if (gen >= 20) {
> -		TRY_DECODE(gfx20_decode_command);
> -		TRY_DECODE(gfx125_decode_command);
> -		TRY_DECODE(gfx12_decode_command);
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else if (HAS_4TILE(devid) || gen > 12) {
> -		TRY_DECODE(gfx125_decode_command);
> -		TRY_DECODE(gfx12_decode_command);
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else if (gen >= 12) {
> -		TRY_DECODE(gfx12_decode_command);
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else if (gen >= 11) {
> -		TRY_DECODE(gfx11_decode_command);
> -		TRY_DECODE(gfx9_decode_command);
> -	} else {
> -		TRY_DECODE(gfx9_decode_command);
> +	unsigned ver = intel_graphics_ver(devid);
> +	unsigned major = ver >> 8;
> +	unsigned minor = ver & 0xff;
> +
> +	/*
> +	 * Decode strictly against the target generation's table without
> +	 * falling back to older generations so wrong-gen packets (such as a
> +	 * 10-dword GFX125 depth buffer on Xe2) are not silently masked.
> +	 */
> +	switch (major) {
> +	case 35:
> +		return gfx35_decode_command(fp, offset, dw, remaining);
> +	case 30:
> +		return gfx30_decode_command(fp, offset, dw, remaining);
> +	case 20:
> +		return gfx20_decode_command(fp, offset, dw, remaining);
> +	case 12:
> +		if (minor >= 50)
> +			return gfx125_decode_command(fp, offset, dw, remaining);
> +		return gfx12_decode_command(fp, offset, dw, remaining);
> +	case 11:
> +		return gfx11_decode_command(fp, offset, dw, remaining);
> +	case 10:
> +		/* No Gen10 XML; keep best-effort Gen9 decoding for CNL. */
> +	case 9:
> +		return gfx9_decode_command(fp, offset, dw, remaining);
> +	default:
> +		return 0;
>  	}
> -
> -#undef TRY_DECODE
> -
> -	return len;
>  }
>  
>  /*
> diff --git a/lib/intel/genxml/util.py b/lib/intel/genxml/util.py
> index 99d4602468..d7d84a6749 100644
> --- a/lib/intel/genxml/util.py
> +++ b/lib/intel/genxml/util.py
> @@ -17,3 +17,16 @@ def safe_name(name):
>      if not name[0].isalpha():
>          name = '_' + name
>      return name
> +
> +def is_length_field(field):
> +    return (field.tag == 'field' and
> +            int(field.attrib.get('dword', '-1')) == 0 and
> +            field.attrib.get('name') in ('DWord Length', 'Length'))
> +
> +def get_length_field(instruction):
> +    """Return (start_bit, mask) for the DW0 length field, or None if absent."""
> +    for field in instruction:
> +        if is_length_field(field):
> +            end_bit, start_bit = map(int, field.attrib['bits'].split(':'))
> +            return start_bit, (1 << (end_bit - start_bit + 1)) - 1
> +    return None
> -- 
> 2.43.0
> 
