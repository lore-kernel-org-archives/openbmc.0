Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A707D606A327
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 14:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7aZVSd2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGCF6PDLz3chy;
	Thu, 17 Dec 2026 01:15:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::634" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797430505;
	cv=pass; b=EiBt0R2SXRGbGgRsfP4m3cUvPZtv7KaKMWm+72w2SYz52J7GQOHiNxPYRSDbYebD60Y7edLtj7CGhaiSSDm62WCn151Z1mur+E7w+5RpMFJwGcRWj3C0fafcd9t+HOUBUCUX7n6/8aNj2K2W12kK1ax90btrwDgfZct2NOk8T4z0pBSU/rN/7fQzOogPX2yTUZzONMNkTGlJqs2AqEWBJbtXzbdE/j88kSx2+/95SOUPDpBw+/CwfX4FgfICM0adqgH1J6meq0K7iqa+K4VU/mYvFnu8nKZktaU2FXFOrFldWfmKmNgJcShQI3Zitmpvf/fM//3U6oSmUbHCbfgtAg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797430505; c=relaxed/relaxed;
	bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=lRWx2SmFmbI7SoFyPYRm0+5Zir7yDMprRS2DdwhX1WIQ693DClymuDSWIJdWQ+5qui2EQLPvG9c3BPvDKV86cA8mf1YQFk0YMYLIiAP9zcd54VHuPGdsC6FRUdpSO58cFAy7kOeECU4fGm0N7hdW5iHGU6oBKeFjfMTok17GTJM90oFLTNlqlIpFgvOVRsLadY1VNh1uQ1SLmi5h59NXoZBFQCN8wkxps6WoXpvDklB4B5fAHXCMemDZ3UzMkZCCV/89C4RK2j6/9FJEUE7zMOwiWJ6pNoQkzhbUEvCsFkIpRjOdlfATFt21O2+agMiunV4ktbGKhZu2xEumy2qZtw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7aZVSd2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7aZVSd2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com [IPv6:2a00:1450:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGCD2ydbz3cdh
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 01:15:04 +1100 (AEDT)
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5688a6079fso14652766b.1
        for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 06:15:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430501; cv=none;
        d=google.com; s=arc-20260327;
        b=qunWy3YTPG9p2sTjsE/T+zfWHiQq05MavHRch085A574WluFdtBnEl8CRcAFbzEpqa
         C4XqXkxf+yG8IITep5Ew69WpYJlEs5Y4U+/PH0qwD7CoLEMgkm0JFAkbDiDT6lM7/d+z
         XifMU1NYMypd7jghZVP5aSTOXKi+Xyu4hdZnLHj+O1ON6g5OjgBNUIYttpEF+IO6uHfT
         HDGzeprEykhQSwPcyDSTtpsKP55Tel+uyyfgC9S1L6Act01jdWq4HipVpEXHZDr7taIK
         waAwYBztZut4GjJ5apkFZsP0I3u3lvJvN6tZ+8RpsKaRmPLsm1uPYLmCAdSbvCQ9ihuk
         MyUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        fh=+cASj3DA3/BPalPAvMmzd5iynDafFplGkWeRxskob3o=;
        b=S3ZEDE4gariWfiIV/bbWNzn3NFNW8X4lgSS0A8BJVk0hEnDDpufxJ8B+4wExnbcLPE
         Bg2PSGzZzi/BFknSRgL8xdp0Dr1bEdxdOR3ICsvwgdZRsljeg/GTLlCK4bGG/fEid8VV
         Ki/Sc3csIL24Y+ZZMBlc4HA6dX7eMCIeKIkKswDPtbCzm4elz8qnSYuCTYRCsoKqR0PP
         HxSXRWXIVBItl8b+2gNr/j5r/suqUpHP8Dc9aYIo9SvER8sX1vjJ4ig2m0UJruBMtIoG
         wxRMxWWdsDBdIscAHqn8eUDSyrS2LDC0TAL4XPzPbi/TtpVvgNNC6IyKg3JWcyTc+IMY
         ycdw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430501; x=1798035301; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        b=g7aZVSd2BQYNQlf36ITQ4nkEwaFlW/uEwoEcC5+R4lslLe9sVOjm0jyrlyolazGDy0
         ao11YqQX8EoGMhG9dghHilB2MkPU5VIEtj+AGAGOwF7XwkgJAmWPi2SRDjyJg1w3RtaU
         lRlJGc6rGg/H/nM86M7puviqfOqLMR8kHhNql4ZV53Vz8wEhmvlvdsaPzOgcVc8cfjga
         /fTqmNHfFm9p26UNr9Z/abRv166l5sym3SfyNVmMKXVZb5ikoThv/sqpFzRK4cAOX+bo
         hVLcZ314qPv/G2iu4CJjyQQ/A9H8ea8IKCAq4QJIK4veQZBz+TWulWuFHFPAk1dShWk5
         umZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430501; x=1798035301;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bU4ivsflOllPKYsIsr1hRySAxGx999y2CMltS9pwEI0=;
        b=Yu8f1NSP8Qc4UoZAlkwOsGkCH9uQaKej1aPdZpphBKAzHoLanh2cZeOmQceBmGjnsr
         2dG9IbOiHaDNjCHLFwMeMtgM1IFA5iKQUyXAaHwZ6qc9+wWWdUkVEKVPDM/bZb3wNP9/
         8jqhzirdAJbzbA8mY5BpSxOYvVvZaBe4NOZRuqMTMs2FXmBjbBRKfSItTdm0TfDxYymA
         VUd3IdCyjrEheLKDZo6SZFRd0JYXCfuEVDsLhzln8GyhylQOpIOV62JRk+C2YDP5F6l2
         dkuYXWPhWyoJiO5GtT5T6bYqBR4j84YHiio6ckeg3zN9Txy01A0RwJ4BYWMxe7z64h3w
         mRyA==
X-Forwarded-Encrypted: i=1; AL+hErHSOj7IJvZIEpwr/xhwwp7Gu7yLfAvTqmNHy8ZlJxiw/SEjovOozaAGySgKySQSLTVCF3FYNAcl@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFq5vCkPBop+UkTSNiksP9CH/lrbFlYOdZUMaxJLpO2ro289lm5
	UpenMmd2dxr3tCQJ5zqr026W0Jz/oYSwjGhdGxflKMXCRNpXFU4OFpg+7pJhKuZPKIxENx/VYMb
	ymHtqBiYxwPQ0mGA8b4msNV1VtceA71o=
X-Gm-Gg: AZFdTZeHcvz/0WPt8U0EQBL/UWOkUq+EIT4oOhsYA9Jv3aCYjUREusNiTXN08gpeWNW
	xEVxMhR6YrBOYQ89Khg0QLUgSKm08Vfs/Ba/GHfV0KIQZFl3YhLWci/tvJmPlOYwzX2GCj7zxw8
	iNJf/04FzwwFuxbrrpM2XMta5Dy7HGBaxop4YrzPqTBIUP09G0sx7c3z+kol40Jc8WtqDazhHUb
	NCmdVg7lWA0to2+zX5l8QjJ0R1sS8zjAxIuiIxF7z5HxI3jZCE7yuYiiOjXKBSbAOtLd9jFq1o6
	mcbVVwLdl1wkDtnG52jGGFxEw+gcXywyBoetJcw5uuB7JKONgYJi+ISEL4mVQE8Yoihb6QPKHaI
	sz1TwayakzpfIX7EBoEEZAQ3bu+FRTEhL2BH1HBCKfa/KnGhltpGf125wElU=
X-Received: by 2002:a17:907:e294:b0:c55:854a:55aa with SMTP id
 a640c23a62f3a-c56915cdf30mr6215866b.8.1797430500512; Wed, 16 Dec 2026
 06:15:00 -0800 (PST)
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797287344.git.bvanassche@acm.org> <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
In-Reply-To: <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:14:48 +0200
X-Gm-Features: Aa3M54r8xGFc7OMP9mStduDkXDgGOT_ehoCDLK6H4CX6LGPh9mKz7vm7cwpqSz8
Message-ID: <CAP6Zq1hCjT+X4pN1nCtQhsyyk67pujVQ6fi=kPDahZG9eX3DNA@mail.gmail.com>
Subject: Re: [PATCH v2 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads
 in npcm7xx_read_fan
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 00:34, Bart Van Assche <bvanassche@acm.org> wrote:
>
> npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
> without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
> fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
> between the > 0 check and the division in npcm7xx_read_fan(), causing a
> division by zero. Similarly, a concurrent update from zero to non-zero
> between the <= 0 check and return can cause npcm7xx_read_fan() to
> return a positive value instead of 0.
>
> Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
> npcm7xx_read_fan() and compute the RPM using a single assignment.
>
> The race was found by code inspection and has not been reproduced.
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index c8686bbd10f2..6e7a38a875fe 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // Copyright (c) 2014-2018 Nuvoton Technology corporation.
>
> +#include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/device.h>
>  #include <linux/hwmon.h>
> @@ -565,19 +566,21 @@ static int npcm7xx_read_fan(struct device *dev, u32 attr, int channel,
>                             long *val)
>  {
>         struct npcm7xx_pwm_fan_data *data = dev_get_drvdata(dev);
> +       u32 module = channel / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
> +       u8 pls_per_rev;
> +       u16 fan_cnt;
>
>         switch (attr) {
>         case hwmon_fan_input:
> -               *val = 0;
> -               if (data->fan_dev[channel].fan_cnt <= 0)
> -                       return data->fan_dev[channel].fan_cnt;
> +               scoped_guard(spinlock_irqsave, &data->fan_lock[module]) {
> +                       fan_cnt = data->fan_dev[channel].fan_cnt;
> +                       pls_per_rev = data->fan_dev[channel].fan_pls_per_rev;
> +               }
>
>                 /* Convert the raw reading to RPM */
> -               if (data->fan_dev[channel].fan_cnt > 0 &&
> -                   data->fan_dev[channel].fan_pls_per_rev > 0)
> -                       *val = ((data->input_clk_freq * 60) /
> -                               (data->fan_dev[channel].fan_cnt *
> -                                data->fan_dev[channel].fan_pls_per_rev));
> +               *val = fan_cnt && pls_per_rev ?
> +                       (data->input_clk_freq * 60) / (fan_cnt * pls_per_rev) :
> +                       0;
>                 return 0;
>         default:
>                 return -EOPNOTSUPP;

Thanks,

Tomer

