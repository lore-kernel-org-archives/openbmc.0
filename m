Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BC8606A31D
	for <openbmc@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdsu3T2B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmjJ2hmXz2yRZ;
	Tue, 08 Dec 2026 02:48:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::630" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796658516;
	cv=pass; b=WjUnDuUQGeXMOjJm4lme8YL3MYvHJCG+JJxXVU9Ji74tAxfCLuFtaw62hhnKIvqHztVLMz4+zB6s4xP/9pitlKs3u5kzTN1YNANBHEFamvdW/qZcNwcfEceQ2qzTUsaPTD7Moq6HRkMlSYdoO2SqLP2Gdmr+01UxUVTYSVYzL/DYZGDfzxWk+Cqng6Pc4JFpHWrpIPh/4ZCTDWiwTrfX/DtybsAGUlWo01QwvAWWHb7Hi1RoE9npwBU6XEwuc/jaixQ3+POoKl6svynb1HvP4NxQ3LjSz6svGDMo6LtYmj697pIcQgZ4CLwtToFEb2R0JVJiKn4f2Xxupt6n49hjKA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796658516; c=relaxed/relaxed;
	bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=JjtvIGs0mgtOe1WrJunlOX0VDsRMkniYLDTPCal0jMeQTEGQtntd2+hI/h2qZ/S0KSLSp2lCn9Xyuwl/5pTCdV2x3qyB5g5Tp86M2htVj4SNW6zL4B5l47lk5A7SF0zJJ6/zL4J4X0quwhweV20gQgeTjM1reOfQCocDplwROPUOac9pNdL4y/xNpbaXEBmqffkReXa8NfjHuWpcJLZp3jeHgIlO08JIafUrbDC6tfaIIf+CBjm5ypscTX+vx8kk3amR3x+krnAFRvyP5wdU5Jmvs3zxa8neA0nQ38RUhCkKSr1Fq/I8tm3LfZa5FcdCjzL7wh+yxHhzDrMyUejg2A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdsu3T2B; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdsu3T2B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com [IPv6:2a00:1450:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmjH0wVTz2xLh
	for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 02:48:35 +1100 (AEDT)
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c52748f6330so373297666b.1
        for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 07:48:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658512; cv=none;
        d=google.com; s=arc-20260327;
        b=SHPO8/kDTaiaDUy74cGCixAqQ/B2U+cRmmZaVgWPLjajJqtfaCYXRec8jv2wUmfRaf
         0BpYJQ9LIClON08U+QbL0HO8/lgA2D3Kmhq02iuSTo9pW/rSng8YIx9YQroKLmu/kn93
         hphHxvfTBwUK3CGRa2Gyr20vyqPccpkpGW78hkEaZEiyFgs3BTIjv4ELdGmhraLge0c+
         tKXKVuoiC1AZq2KPaA2dGuJlFTEFMjUrwt0vERYs4Wg8Z084pYhSYJxMrFJld7EcW8xk
         ZBFWPe1hwaEFkWgo3MbT+sI/doTp/OOxPiCYRC/dLkBNxqGApGJ/2JI/YRjfzwW8biTa
         9VKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        fh=JtQU4a2Z9xdb8CZv0TSbZ7ZQ1P9wJvwI58KOz1tJ0Vw=;
        b=op77+my1A5ikgpceLauDrr7WSiVU/TrkYy0E8YGtHahcs9ANSOjusxUqc5ufLrfMdy
         Z8FDD3U4P1YlkLrpooHux5oUmXbFJ4YfQjTw1ubtHZbDrjlUMLnJ9KsUMRZOKAMU1wqd
         LjwdqbhmNJsi+BxFIE6tY0xQnAcruIZMjCw1wKV9ApVsprsvebvhuBLNHAcIeqEujL4t
         KpQNUYyoOrU3XMjfjh8bkr6Y7BaniVOVobChlG9yk43Mkw3/QrL8DfMCWNFx1dlbrjFg
         jyVe9clYHuq6KB2VpdWhYtDt/MF1jZeOB3jsL7+0yGVlb1sNG9go/Q+dc2vS2AdwubyJ
         VGWw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658512; x=1797263312; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        b=rdsu3T2BfbUL8fgXcowB2DKFaxQBObIZ+RYGH2fzt2cyLrSMpetIs7YMEOBvmUAOfk
         QVztfRdG01Rb8dgh3MTakXvM7Vj4vD7go0J2URcNhhqUSPpjj7eUts5DdljGmKDTkoas
         kGihFyF7m/lNQBqRZvtibrMtirl6V+AqoMg2FvgkwzH1utuXjLCUv83gcPQP6foAbZ2t
         plGcrU1K/ECh3uLzkkDpTMl8SKOO+QYR2zXxEbbTMKKwzYYHm3Lc+gQ1GAgatjCplufc
         XBc1chiSB7TqT++tHZjiEqKZfsl+TAhq6rsv5/lO3INZB/W+1k142p3DtgNZgq8BRK7A
         fLsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658512; x=1797263312;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        b=SPQzNHOAmK3dVr4fE0v8Y+TxSe3pq/1v4jX1xCVck8sJA+AW/4X+hp7AUYSFAWqM85
         ZNLONQZl7Y5eH5XZD/T6dM+SXeq/tpgEDP7XeZyNFGoufa87uDZSyqf8X64aL6Z+mQcg
         Xnd4Slfe8tnxKjhAS8b9Ng3VPk1tmVUMzph8Kc8CQuMoZKcnWH/3TUUFo+LquGeHu5qs
         nXgit/Py3WtCQKZEpHGo7ZSkITNq6Mo9sqiHp49t6h80Q/Q522MOXHMe5o4c3A0R6Rix
         He7F74DfaeDCUTROTtywkwnfjKCeYpj0cmOZNI1sgoAKvK2/jygIseZ7phaxMMDIv2tq
         g3hQ==
X-Forwarded-Encrypted: i=1; AL+hErFDkoDIRn48bBB7BQ42/KoR6Fj0z4oPnUF+Ab7UY8qiQa11hcqndsj/JjUWVLFP82o3fHyP8sjz@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+d43xQzhPQieOual1GpcgTkwabVZhL4XB+03Bce5aVWy/bxX60
	WUKVWMBFh5EkuWh6SjrzdR3WqUJ/vQhkCFLahdAG5+lCknfapmtJxZa7DWBGvm/bzJOT2OPShCF
	xN6zqY2OQ6YwHSn8DPWq5TxkmLAo4JFo=
X-Gm-Gg: AZFdTZfRwdE2WtWDvyeBvLQZLJJyoSYPObx7Mc6B7sepHzoIplKAQnekH+nMKI93WvH
	l8CSEACX/548ZcUUAAJXV2jWk52H/NUE4KWTeX5r89xhcsdcZ1jbwkCtP128KoJsgbQeltkz4ET
	DU87CfPG7b73zJEMZxGnOlb/4tJI8cvoJUFbER0R1fuQ4ULfcGsCRZofI7CTeZGmRtUl9TC5Xni
	gfS9P2cRMQQlaiVr8YaTurt/j/JvNvihVgPSZ6H2hhOnjfmIIfhYWsIwaBbIOT0ziKHBy/cMWWc
	qbPODgLFgIQMUdmQowDtxa0va2vmgVffMHolbYrbWj3CDRuzQfdIFnOJDPDMwlJGcGih0yfyxkw
	N/sLq43PdcaJ2p0sPcGcXp1ROV15PtGm4WjddL/p/6UtFq3hKdXXJveP4N9Q=
X-Received: by 2002:a17:907:9618:b0:c40:f89f:d91d with SMTP id
 a640c23a62f3a-c52623457cemr649597066b.28.1796658511764; Mon, 07 Dec 2026
 07:48:31 -0800 (PST)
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
References: <20261128025224.2680046-1-william@wkennington.com> <20261128025224.2680046-3-william@wkennington.com>
In-Reply-To: <20261128025224.2680046-3-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:48:19 +0200
X-Gm-Features: Aa3M54o4whbnxZ2kgDFf06-TzB0o3dc4-0qK1KNhIhNou5KZTnpRe3GZgDOY30E
Message-ID: <CAP6Zq1itnC8WdXLQB8X5kgvKiTqEx4OJcTP-X7dE=anRjZCA=g@mail.gmail.com>
Subject: Re: [PATCH 2/2] clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock
To: "William A. Kennington III" <william@wkennington.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Joel Stanley <joel@jms.id.au>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Thanks for your commit.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Tomer

On Sat, 28 Nov 2026 at 04:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> timer-npcm7xx starts timer1 as a 24-bit free-running down-counter and
> registers it as a clocksource, but never calls sched_clock_register().
> sched_clock() then falls back to jiffies, which leaves
> CONFIG_IRQ_TIME_ACCOUNTING disabled at runtime and gives coarse
> scheduler and printk timestamps.
>
> Register timer1 with sched_clock_register() using an inverted
> readl_relaxed() callback matching clocksource_mmio_readl_down(). The
> counter is the one the clocksource already reads, so its 24-bit wrap
> (about 1.3 s at 12.5 MHz) is not a new constraint.
>
> Tested on an NPCM730 BMC, where sched_clock now has 80 ns resolution.
> The driver also binds nuvoton,wpcm450-timer, which was not tested.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/clocksource/timer-npcm7xx.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-npcm7xx.c
> index c7377f30e95a..f4b828d7c183 100644
> --- a/drivers/clocksource/timer-npcm7xx.c
> +++ b/drivers/clocksource/timer-npcm7xx.c
> @@ -14,6 +14,7 @@
>  #include <linux/clk.h>
>  #include <linux/io.h>
>  #include <linux/clockchips.h>
> +#include <linux/sched_clock.h>
>  #include <linux/of_irq.h>
>  #include <linux/of_address.h>
>  #include "timer-of.h"
> @@ -166,6 +167,11 @@ static void __init npcm7xx_clockevents_init(void)
>                                         0x1, NPCM7XX_Tx_MAX_CNT);
>  }
>
> +static u64 notrace npcm7xx_read_sched_clock(void)
> +{
> +       return ~(u64)readl_relaxed(npcm7xx_to.of_base.base + NPCM7XX_REG_TDR1);
> +}
> +
>  static void __init npcm7xx_clocksource_init(void)
>  {
>         u32 val;
> @@ -184,6 +190,9 @@ static void __init npcm7xx_clocksource_init(void)
>                                 "npcm7xx-timer1", timer_of_rate(&npcm7xx_to),
>                                 200, (unsigned int)NPCM7XX_Tx_TDR_MASK_BITS,
>                                 clocksource_mmio_readl_down);
> +       sched_clock_register(npcm7xx_read_sched_clock,
> +                            NPCM7XX_Tx_TDR_MASK_BITS,
> +                            timer_of_rate(&npcm7xx_to));
>  }
>
>  static int __init npcm7xx_timer_init(struct device_node *np)

