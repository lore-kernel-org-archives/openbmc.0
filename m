Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27717606A322
	for <openbmc@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNuvgxtO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmj00kNmz2yNj;
	Tue, 08 Dec 2026 02:48:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62e" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796658499;
	cv=pass; b=aRVxfvij+7ksu0Cq+1Y23QhKtu7Vifv+pA0fmQMM5r2JC64gjlaqVVQ14yiSZhybfE6OakWhoHnMrv9kW+qADHgy0HmL6E+QHX2DRMCqznfM7ky4RySLhfo9A6pL2IvJ7E00jflbUQJJtcI2bBnMSDHstuzM+4MHlTWwBzKCGyuT6aDycmI1rsWQ52KD5t4QP75tsUb1Kri/IQUvA/PD7+TW985HA2aKi35jjG3XSUKNvt+Umt7KWt+qdV45lVfSACUvDC4to+tbqJ9q+ZA9q4xKMOX152Bl502lvO3O+MQPaUYrj6ZZswfKBdIBhS2kQYW6VybVQ+aMtTxs7nXahw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796658499; c=relaxed/relaxed;
	bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=XdDsV5T9bqlietHlZMpf39ptk3DnyZqJ78AZ918xx8uQxXZ9x9i+IgZvZYmEEpXjew9QHFi+iUIrx+Ducnd2Dd7gLWFFmimRGMKZEhPu4qXDImcWWe8VA24NgQej01E4E+eZHLY1uEtXAFMt1GHzXHaCPfM+napC5A2Q5fgHxaeDKos/9k0dQAEMBzqhgMBQX7GdHmZZ6ilUmZvdR4KRIdAkXaV5l9WHPLTRwEobSDEGTxCEY2cP1gVDdQ/eb4r5nZJN7sx27pDn16dtYwoHy97v9gmp+6adxoJwXlax+xn9ut1k1qp4zWA+E6rEvPHc0zzhKNVboFfRkXCDijQInQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNuvgxtO; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNuvgxtO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com [IPv6:2a00:1450:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmhz0cZnz2xLh
	for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 02:48:18 +1100 (AEDT)
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c526cd606f0so376530966b.3
        for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 07:48:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658495; cv=none;
        d=google.com; s=arc-20260327;
        b=F63riTxEKVg5dcKCrmJ+IhcKi7fojMHoH5SP3VMgJmT0D+pa5VXRNQDTAlmGPnoen6
         vsf7oEjobS9FO9HzBfnv5KeM5rqd9q9u7fwgWU6Qtu+OVLG6SBITpe0n8mkYQ7+QDwtd
         YvVUEKEnS2ZLJk2uak3ZEflukr3RALnHqDlfiit/jNOmqh+BrFDdf8FH2pkiLNQ5P769
         TvIvJS7LPcuAffP4LzkWDC89goT7I0ihfTwhvcP8Gg+XBcsW55E0o2/bCX7YJXiWr3gV
         uFhQxD0jfW2tPu5UJE4qaX7IJ6+U2jSFHfSUbuspcoeBkeF/MgS5gdycCwlA2B0UU/GR
         0iyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        fh=PNvFx5puWcJvyM5gRFTFdz80mGaMFfw6P3jGdgdc8MI=;
        b=L8AbSoSiKvFW9KZamlb0Qnu7kvVsm9skZOidVDieJoxrAKkBsIV/91bPzjydIkyYnq
         dJ+2UzbMDylWu+/3wl6Zpr6pl46kLbuJabR2x/oTJxn+7sB860O0qTZ92VVuD2Uzb0pQ
         HJxXMTxUVEqW2Kp//RbvLrzl+VJgbzNgf+8Dwf6Pfgmaei32IfR75ycxGZNv6rj7aeoM
         ai/Hdxnf9GfTKkuRJpzduEVN0Gb3sZ38lyc8N3vlfS9L+XsGKreGKCkdm2ldtw3hGXnT
         CHAHjBcwvpyglvEAszLnXErmKHFdZ2YQBFvjmWFBGlfggOFz2Xl+NKKRXx9NutaA+ysj
         /g5g==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658495; x=1797263295; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        b=oNuvgxtOMT1BtghwvG9qtrl2F5TNFC6/7VCtlxinf6ZBx3dIZxvqqwf4eP+cNBEbLu
         d7ElkbXLSJYUIJ0BNoJP4391yazyuYLfzSvhel20Tb6oDifarol9IhalvgOHdAlLmr+P
         TKR9cOyl0Kofnib/n2p8HR8hLJY5eGYd7VKcnQFHq8V+LosaM4sJIcKkwBkTrADtdT35
         GttD/xOLn4byH//9aDFrddMRYMatPo2NWFuPuxUv62tXGFkHu9isHXUuCZttYVSo924e
         9NDp1c/UFGDsRP+i9cyQEu5loD7QUq+NItfKYFKs9nvvCNPR1wgClTWRzFnJ8/WJJHFf
         3/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658495; x=1797263295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        b=q1u3uaeY2+62aLtKjGmMfZNgeS/iFHmcWjZP4SoB0gnRqiI2fxo8sSEAYxuKU+FmS8
         baumFLEPbZOmeN5Lp3kSHyu2IuIJIv55JbjRt3UAkiT6WdC1pX6gPlrf2iWKS85IUOyy
         hrwrY90JDPgEvHGXg6lVQBDxBtJPBu27njMWgkQAuksFMCrJ8ibRn2QqkLuysgecqh0h
         ZSawxnjScvDXMiiNUPEsyDanwd3J7AGaVaFwBpPTxVY7uLNeBfj4yu8PiOaHZRW7/4bp
         ZQF0tbF/mkgN7GNl5I4ewjHXI29czJS4k3U3rc/ysebFiI/2mS3YPMiMIZyD5coYJK1u
         /aXg==
X-Forwarded-Encrypted: i=1; AL+hErEjCq5U9wA5Y+cpSCSFwe5QAJRTSYE3G3ve+Cep62pcl1S3uHMyYsRb1dq7COrMkOPY0qmCxIYY@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+EPfbBmHW1Tm+XE8H5tziUTgxeatuWXKaeQwpmX4Do+6oYBtgs
	WZC5KpBmL8gCswfKgpI17x+lyKQHhjv7EUNJDzks76aQVVj8xKhCdU/bpU2tgojIeTEhKCFN8pq
	Qu1i3wPHkDAP5sAzVXo2km4lBl1W1gGk=
X-Gm-Gg: AZFdTZdryW97UYZyRcBHF3jvtgrP+p0mgTxxCPkShVRJ8ch7K07IVmClxyQbVYz4cOC
	3E67nCi3SFoZiwVPsg3JXdKEE6ikrgLxkXN5mOs2nUJSmVWmw8MVhMhVCy/C+YLcoCa5m/7ogET
	4YIYK9TmoEGqppz97iUnCvvjRKMPwXEl9HfUWwaW9wIQRVTG0aVH0Pp1jGziKADxUQ6XNkOsRQU
	p77rJSqnJOWgNmB8GZiv1xiQV3i10RcGpw5h1QwDcenl6zO6pfzbIfb4/nfi6lfAEic24m5xnz2
	CZhRwkpILTuk2ugviaNJHlChG0I9S3byj0389pnnYA9JT04fWjX3nw3FGIrRrpBaCPkEiLY4eOz
	iqv0pO7zBLDN+nPABcp8l0sGvkkM1oT7spdTjkg==
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id
 a640c23a62f3a-c55518543aamr272349766b.11.1796658495313; Mon, 07 Dec 2026
 07:48:15 -0800 (PST)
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
References: <20261128025224.2680046-1-william@wkennington.com> <20261128025224.2680046-2-william@wkennington.com>
In-Reply-To: <20261128025224.2680046-2-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:48:03 +0200
X-Gm-Features: Aa3M54pGzmRGvamBrgDbKz87FrDkXoGsRSQ7aLtpUQAKVnFwfDtio7xNRNYTRwY
Message-ID: <CAP6Zq1g3OYKzN6gwBzRpd4XsqAnK=mHHEXHoo836T7JTT9TGCw@mail.gmail.com>
Subject: Re: [PATCH 1/2] clocksource/drivers/timer-npcm7xx: Fix spurious
 timer1 clock warning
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

Thanks for your commit

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Tomer

On Sat, 28 Nov 2026 at 04:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> of_clk_get(np, 1) returns ERR_PTR(-ENOENT), not NULL, when only one
> clock is listed in the device tree. No in-tree device tree lists a
> second timer clock, so the existing if (clk) check always logs a
> warning on boot:
>
>   /ahb/apb/timer@8000: Failed to get clock for timer1: -ENOENT
>
> Ignore -ENOENT since the second clock is optional, add the missing
> trailing newline, and check clk_prepare_enable() for errors.
>
> Fixes: db78539fc95c ("clocksource/drivers/timer-npcm7xx: Enable timer 1 clock before use")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/clocksource/timer-npcm7xx.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-npcm7xx.c
> index 9af30af5f989..c7377f30e95a 100644
> --- a/drivers/clocksource/timer-npcm7xx.c
> +++ b/drivers/clocksource/timer-npcm7xx.c
> @@ -202,11 +202,15 @@ static int __init npcm7xx_timer_init(struct device_node *np)
>
>         /* Enable the clock for timer1, if it exists */
>         clk = of_clk_get(np, 1);
> -       if (clk) {
> -               if (!IS_ERR(clk))
> -                       clk_prepare_enable(clk);
> -               else
> -                       pr_warn("%pOF: Failed to get clock for timer1: %pe", np, clk);
> +       if (!IS_ERR(clk)) {
> +               ret = clk_prepare_enable(clk);
> +               if (ret) {
> +                       pr_warn("%pOF: Failed to enable clock for timer1: %d\n",
> +                               np, ret);
> +                       clk_put(clk);
> +               }
> +       } else if (PTR_ERR(clk) != -ENOENT) {
> +               pr_warn("%pOF: Failed to get clock for timer1: %pe\n", np, clk);
>         }
>
>         npcm7xx_clocksource_init();

