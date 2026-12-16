Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20084606A320
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 14:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYkHO5Of
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGCv43tlz3ckQ;
	Thu, 17 Dec 2026 01:15:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797430539;
	cv=pass; b=F1VSOFRrREcum7P7iKYX0j09S4rZxVA/LAwD9uqLmFPtOoyKNF5viQJOfutEPqQZnMborPTOnOZwKMfXsypnn78SrhiNWgginlkGrKOJD9OCXykzzWvgXQ+BAg7XNhOssAKAK0V70cqQ9EaHbZuv4JA4L3vBE4ZNygJerx7DFlp9PLaW1HeUoonybPoby/DCYscN76qWuRhZ/ARjxKbzu8tmty7/7ZO3HxOYwx0tV9kvoT0iHfhV00/z30s1ZQFPp+LqUaR91ZddxdZ4qQbIkIbCM8vShsIJ8utVQ/xovZATbMtIj7ZHTas7ruY36YnA1t4zvNR64ppo2EZtw0Qduw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797430539; c=relaxed/relaxed;
	bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Z0h23AaVTr54Y+EFj5fXAzXGiNSVjHjXSiA69TVBOKwZ7zXXHYTR2J++9nx20Xs8P650EKwRv9spxMyjJ/ysT1GdLe5/7nHQGgkCuVHzTuPb1Mrt4PW+XvokT53eFOZ0qAMSd+A+DFA7oOeA04csC33PyurTp3g1k3c3ST171OzC8Vs6C14bzT+sP7fU90DZpjSb6ayv5g//EMA/gJTZmSfmoOGyVhaVa8QEJqqfb7HM+gbUHccBqlrezEbDhsJ5f9a0DzK8hS892sKrxG5BJy4IAJNlT7Y8mNBpzMn3nkMrc4XWOzZuYjKUfjzgk0MBJgHsSzCsKWiCsQi1KCcXyw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYkHO5Of; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYkHO5Of;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com [IPv6:2a00:1450:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGCt2xw3z3cfn
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 01:15:38 +1100 (AEDT)
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c566eb60272so189406966b.1
        for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 06:15:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430535; cv=none;
        d=google.com; s=arc-20260327;
        b=fvLIY57zDg92qA+43ebHsYTvjqvKK5b0VquT1mi1Rikp1oX3RJykmyY5NQsJKOA0JR
         MKJ+/TJqlbpD8/9VYMOLb2DRvK0ir5FUwFFWEqIgggCZn1ePEzKBmxZjsJ93mGO8tt0p
         fhEYPzULjNVdEXSGRFb9EgyMJsJuZo6UP1iWAbaXOR8A+PsZINyW6URXLjXT+cZPmG4F
         3hyt97sweaxypJ+CpR/6PdoGrw94oLukGn8SIQ4lvZfat5CsIkRNinbd3BypWLR1Lwka
         C6pI/+y5uCXDvOW/dhVOvgKm1AYS1P/WPaJv9VfSWCw28Iw/16l1fJYLsYuL5yqpGKf6
         jXmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        fh=HiCrd/HrvV999tmLpcFwZYLxNp/6fowAHbQqrY7pb+U=;
        b=WIFaDVxKPgS+znvKVm0Ego6kLQNrpxdcUX1a9DUaRwh201MvaU44EROISp5ItpTKKO
         IP5hKK+e1xaFKZi7qf7hTJt72jpngk83B8o/cnmu/heW/6rQKqdc7i9rN1FG/fQ/Ar3I
         J8GUkINC47hr5UH8y6TWRVSbdts9OKNRZfRByzwla+94/zMRfMOgAXgS+ovEPDLgPrSM
         FWguVgi48bcExg1b2L62izTYVqagaBO8OqxR8czqYIctsHRW8MLkvoRM3C6ZdQJ72niV
         q/Vd5ddMLDhJio/FbTfSVXRAOuFL42geU3xywvXY9PeiW5tFgp5NkAkIyBOqeX765dfI
         pqnw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430535; x=1798035335; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        b=GYkHO5Ofm/hwhP8BbHgX+id6G5lmTbRa5B/cM5YLzVWWLhCVdbHHgi54h2VvFQmkLy
         G2tap/C8RJK3/hA7f2y2gvoGc4UGr1CTMrRwRtbaYNKHwkougBpZ0HR8G1WivqrCfkrI
         nRKfM7avg1XVBISieibXIALsT+Fg0vV7kWireH4Z7I4jN1GEADla5ZHZ+cdllUolaHsN
         wSdmglEY2qVNRA10T8EqKyudW0ptiyjD8+V4lI7r2SY9mDnJedLhMySwZNwr34QFo3Tu
         ZScJ2xAUec2s/MSfB39TvNCTvba2/MLEJthGOJSeuOGuVtkN0UywSFe6hwTVaoXiAk3M
         UN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430535; x=1798035335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=05Y1/ZLaX5n9n6uXQraOqIXdlsdsW6hQl+RlG8Y5QKg=;
        b=bOHZ5HXP3gXgrmDMT7+D+c65UViqiOvN+LNMHD88oG+/OJUyB9eCNUVXa4mydzzMqO
         PwFv1Z40zos3l21jguKVoWp3lNiPjtka8sTjv/e3DJ/RVtwfApPJGuzVFK1EMxfL/5OJ
         RVif23AT1lTXOQBoAQi77A+z8yILONghEABCmfFKLHdjWTBbhbLLl39fu8z3AggRtozu
         NQlOE6B1d5hHxFS9JOXqUZHAxjkgThFwuXoW/diLE+AVRLwyZB8x8fNT4GePqf4OZIym
         aqcGSCZZSu2MzDVDO6VoA4MLKuZoE7NM3pG5f+BGwsB7a4mWVPUA4EKBWxL54OMz1Xqf
         HodA==
X-Forwarded-Encrypted: i=1; AL+hErH8pOqGhB/me7DIiagYbi8oN5dRKyj8XOOIdI5svek0JWNYW2cUV6NcRnywafl8pDC/jbkzzGsA@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG0JAcva+RIr0sgEExRiL0QtUGCOlNQJZ7er3MHuuRIILhwNL7B
	Mncy8bQc5lLK0xXFvF4wxI9PzCzdk0x0M+QXCJa1QPXcpejCcVb7xXPb4agS5OeL+32px4t6CFf
	GsEDDONIcaacUpkIAwPC//W/YFRct4rJMPqX9
X-Gm-Gg: AZFdTZeYLYWMCLbPLEkC+CcqD7zuXq836nByKy9cOwK9C5R98pbntAfadG6hf7dWY5Q
	2dxrH6pF6rreTjEsVTowzN5Ld/aExM/ZAqkzuMSn2km7RLW8p8/AEu3Hr2AtIhhVDjehE4ugu/E
	2wpVObBgzNld9tELECeG7xAL969awvztSe2Bw6EJmBhroh+X3SRpwx0LLv9sntviDOdkUvp/Vno
	Q0oSqu60guvcrWbu4x+cwBk6JENS6ZkBp5zRIsR0yhwElWWhcEu7WHHjp9LzC4YkS0QyKCLLfoX
	rtCoSrtEa15cUF06yA4qpmYLWultaiZ3DjSYzJq9gKteqmd9lINKCpp+4sL2oAvGXU1gaQNfuEZ
	63vOrA/ymkvPK2zx3iUr6rDEJoHWSZlhdb7biKBMeYNoaqOZCRHdwfYrWY10=
X-Received: by 2002:a17:907:1c89:b0:c52:5c9b:ffd5 with SMTP id
 a640c23a62f3a-c5675207196mr213117066b.46.1797430534721; Wed, 16 Dec 2026
 06:15:34 -0800 (PST)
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
References: <cover.1797287344.git.bvanassche@acm.org> <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
In-Reply-To: <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:15:22 +0200
X-Gm-Features: Aa3M54o920E7fK14Jc7QGCEfXyvwtE8jYWj5MBascX92C1mnUFZ5IMzHmzYA-oY
Message-ID: <CAP6Zq1g1bWC3YwsGfGBXVWRqxTCQR23yva8D5T=B4Eiy=--VkQ@mail.gmail.com>
Subject: Re: [PATCH v2 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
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
> Invert the FAN_DISABLE check in npcm7xx_fan_start_capture() to return
> early and unindent the function body in preparation for moving the
> spinlock acquisition into npcm7xx_fan_polling().
>
> No functional change.
>
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 85 ++++++++++++++++-----------------
>  1 file changed, 42 insertions(+), 43 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index 6e7a38a875fe..bda67520ef36 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -268,58 +268,57 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
>  static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data *data,
>                                              u8 fan, u8 cmp)
>  {
> -       u8 fan_id;
> +       u8 fan_id = NPCM7XX_FAN_INPUT(fan, cmp);
>         u8 reg_mode;
>         u8 reg_int;
>         unsigned long flags;
>
> -       fan_id = NPCM7XX_FAN_INPUT(fan, cmp);
> -
>         /* to check whether any fan tach is enable */
> -       if (data->fan_dev[fan_id].fan_st_flg != FAN_DISABLE) {
> -               /* reset status */
> -               spin_lock_irqsave(&data->fan_lock[fan], flags);
> +       if (data->fan_dev[fan_id].fan_st_flg == FAN_DISABLE)
> +               return;
>
> -               data->fan_dev[fan_id].fan_st_flg = FAN_INIT;
> -               reg_int = ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +       /* reset status */
> +       spin_lock_irqsave(&data->fan_lock[fan], flags);
>
> -               /*
> -                * the interrupt enable bits do not need to be cleared before
> -                * it sets, the interrupt enable bits are cleared only on reset.
> -                * the clock unit control register is behaving in the same
> -                * manner that the interrupt enable register behave.
> -                */
> -               if (cmp == NPCM7XX_FAN_CMPA) {
> -                       /* enable interrupt */
> -                       iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
> -                                           NPCM7XX_FAN_TIEN_TEIEN),
> -                                NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> -
> -                       reg_mode = NPCM7XX_FAN_TCKC_CLK1_APB
> -                               | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                              fan));
> -
> -                       /* start to Capture */
> -                       iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                               fan));
> -               } else {
> -                       /* enable interrupt */
> -                       iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
> -                                           NPCM7XX_FAN_TIEN_TFIEN),
> -                                NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> -
> -                       reg_mode =
> -                               NPCM7XX_FAN_TCKC_CLK2_APB
> -                               | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> -                                                              fan));
> -
> -                       /* start to Capture */
> -                       iowrite8(reg_mode,
> -                                NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
> -               }
> +       data->fan_dev[fan_id].fan_st_flg = FAN_INIT;
> +       reg_int = ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +       /*
> +        * the interrupt enable bits do not need to be cleared before
> +        * it sets, the interrupt enable bits are cleared only on reset.
> +        * the clock unit control register is behaving in the same
> +        * manner that the interrupt enable register behave.
> +        */
> +       if (cmp == NPCM7XX_FAN_CMPA) {
> +               /* enable interrupt */
> +               iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
> +                                   NPCM7XX_FAN_TIEN_TEIEN),
> +                        NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +               reg_mode = NPCM7XX_FAN_TCKC_CLK1_APB
> +                       | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                      fan));
>
> -               spin_unlock_irqrestore(&data->fan_lock[fan], flags);
> +               /* start to Capture */
> +               iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                       fan));
> +       } else {
> +               /* enable interrupt */
> +               iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
> +                                   NPCM7XX_FAN_TIEN_TFIEN),
> +                        NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
> +
> +               reg_mode =
> +                       NPCM7XX_FAN_TCKC_CLK2_APB
> +                       | ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
> +                                                      fan));
> +
> +               /* start to Capture */
> +               iowrite8(reg_mode,
> +                        NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
>         }
> +
> +       spin_unlock_irqrestore(&data->fan_lock[fan], flags);
>  }
>
>  /*

Thanks,

Tomer

