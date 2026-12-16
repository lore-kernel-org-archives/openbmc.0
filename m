Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4A4606A31D
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 14:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQ7wgOHj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGBg1MVLz3cdh;
	Thu, 17 Dec 2026 01:14:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::632" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797430474;
	cv=pass; b=Cipf+WHSNUOjsp8usYuBsoHbrL/KDFirPtd58Pd/qF4+HKWXlnzk38bVu0URxecnPyoWgm/N7ZXLS/UnIi5vn3lp02pnQFEb2NVigpjeConwaSJqow6E9ZHtPODaRMnO8USZFYSH9U66Uz3yTH+ssWw2xUW85+eOHxqcmWDxu6uOra5MMZ8TrBbtSStEYRnskFUK8p/yR58Dh4LfKp70VJkv/t2sN0fDTSOiWk8gVdMAwEsiqbHuCM3P6u7I/0d0TnLzhBgXg6deoBXdg5NwsPBx6isVnKYLhY/lxHLMXZpfhQ+b42XViSu/7kNAHSRd2mExP79gsophVa5B9tmibA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797430474; c=relaxed/relaxed;
	bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iCA9ZuzBQZNeSb138Bdvcgmv388rPDbSIAaWVkyCCgfZQvyq3U7FhuonPCMvLn2UFM8Zmv7/DY4f0lArM4IJI/roi7Uz2lszA7H/madriDDZwUZfdFP2Y7NTV3vtPYSUzkuZ9Y2fuhoxApXGoRDYZ68ehspaTcLAZCs06Qrmy0Z5nKlu0BHA5G/9iFpjdrdDNa3xXtG51z1d04IOSRuxMrlt8sibUyXY4d69+F+DT9ozp0l8SxIKvPIZVVg3q5wbxQpNeZjRB4rToTnmPBYV6voIaoClJLEqVA0BvNn9CSt40U5S3EKnxFNHFiXNi2Jlz8aCficyBFATcFiXjxv+UQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQ7wgOHj; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQ7wgOHj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com [IPv6:2a00:1450:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGBd1hNWz3cSJ
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 01:14:32 +1100 (AEDT)
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c527383d51eso12369766b.0
        for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 06:14:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430464; cv=none;
        d=google.com; s=arc-20260327;
        b=hv/Jo0CWmFMhydYSu4twNVylG8L/aX/uMg/pFOwAJc6RoV3LP7Km5HlhphpmP1jsjE
         NTrWtEiMt5XGnZ29ksS/mertyRlkBTUWuz+AoWbjJ/2ufVTRCiBknnSY2w9S3/forBzX
         YmjzttqveM/j1NYbqKYNPOzUEXtWiylGIjTFodSaJvU+YTpCXAfl0Hrg4Zuyzne29i+P
         s0zUCaxsnP4ddl/0G+/qUo21iISXb00cNK5h4czxjL6hlYyeiXdP4l40n+p6eVvALc8Q
         8ZFbIp+9FeryMB0TcV7ZDaNfezGQXOz4PQFjK9Z/5FU3Gc0qtbKRqc81xDr7czxE3FjA
         qZ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        fh=FF+oMOOjmSDmnw2kF5mTUOZ4TryXn+TIYtTsufRQFuw=;
        b=NlfFtGN6SMpreFHyP96SL+5YK1LrIvp937HVIeEyvKI//e5GjlNaVaCmGZWvon3nEA
         bY2kgiv+1CHPqhlMfHVnYmNWthoy6FQKRxI7Zth4FOw2L8jTo4l24xuZKsyahjrLwVEv
         ELMbrPMTrWYi50L0x8sLA38MU6iY8w7Qf42sL9plB8TRg8OY3s1SZJrLnWyk6K3TOaW+
         3ZdegeFCkn3NRWjlhhytjkihTFswrz2mtzmKfbDvanxXuZPSw7Q5dhNx7sCTTnRILkno
         rKRvl6TK0weLaCaXu3PJASyFza93//CwYujzr7+90bjePzQoiJ/+5To232qRQ5w7nzf6
         weSA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430464; x=1798035264; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=rQ7wgOHjaN3KXoVgDCDkwcqRJwGmMDtfqfuFi9GwrW7WIGPzssxOJOK6Ria+aLp+rQ
         S0gAkx4WVosW9lumEnZUBPtmvyC1IwCfnDnnF+8jehjkSlHWHUyKmA0o5J9+Dgy5pGW9
         LFb/WJDJrJyrEEkQPUibbgWhgocgCJrJDeT1L8eBCDW3HQkIqZyeDUze9yuwaqtq1Nkb
         ePcynFl5W6uLy6mY467FqWOBit0EA9b8iapZ6AH+z0ACgvzSGZUCNbOiGOZ40nf7brti
         GIPuwZrqXtyMyVYdqbVzRhNcZLWLH0Ypfnr0vKNLiiRrSVOwJn8a527owhpE7GWDqUWR
         um4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430464; x=1798035264;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=nYNrPtiX4VJXwdRKscNMXzyIT6OyXCZANEwqeMK9Oau9N0R2g0GoTwwjt+/l9v5Kr2
         72tBuJwBLaU1e2C+Lgb6PBJBfkDjH/EErMCeFoGrhhvCodcDg6KJySWKfqn+N2dQ+QkD
         PlrRoGFX2KbFZxIk3ettYqCE++kjNsEgjGN6/jfO+ibTKojCaCWdH9ndSHwwudSOOPyd
         cpsY0WZbezH0kuSHF5a9CdunbhdOCaXEqTfeacwvfsgYipu0TufcGTL0VQ22HF3CD8ar
         uSRk+ryhpN69TB4jgCkOE9q4WiFmZJtlBcvQF3qAp1eK7UYMyfZmBVqQ6Wh2f2rRPGI2
         3zSQ==
X-Forwarded-Encrypted: i=1; AL+hErGd9gkYKvCieSoky7YOU6pJu0Y3nuuoIh0C+YzrV8qCESuhxnlRDM6WESAT+VnLqgmFdNe/kkhV@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFfbXR5+LlNtkeYkkWK2eazS9Zx5vpw/Q5F9LMLWR15/JK0xjYH
	MzZ5pZlEAYzQ4HUNWcpkbe063cx8BpWw4hg+v3WsvkJNzsSL7qLPYPJEDXyMpunC3L5VQrfglD9
	dDin8MLzAC5WUatgo+qdc3J2L3KnH6qU=
X-Gm-Gg: AZFdTZegEENvIR9luEABaTFyqQRLHjUj+VruwMj4wP13Q0Hckp8E8Yda0RdAZ69i5Zs
	/TbjILH0ndFFQtQGcKqJTE6LUb0fPtxSLRLtNlYbrEw9Ao+MULT3qZmudBXFclV0a/knJFI5HwM
	Zu1cgxtDbLDT2bkbZudFnbUSFVuaO3TscWZ7hJdnZsPwwhYmLTiz0gsNlWo7cz0d8bBS8SKC++z
	bW7h6zMmZxrnlr9Md37jXgh2a25ss05Fsz+++PFHZip+GJ0pwinjw2d3v5+q3fsQOb0Z0w/G9FA
	aVhEsrEBzPuK1PgGfoshYm+Ff48857YHoC9fPiSs7BYksPHhd9UpxxEuVKDKX5zzbkfG7fnR3jt
	fvC+Qfqbe596jlAv8zFtqCN+IsfiDtyPhTk62pJcstX1IsUHdjd9FB4PVJGU=
X-Received: by 2002:a17:907:1c81:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c569105c16cmr9693666b.12.1797430464046; Wed, 16 Dec 2026
 06:14:24 -0800 (PST)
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
References: <cover.1797287344.git.bvanassche@acm.org> <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
In-Reply-To: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:14:12 +0200
X-Gm-Features: Aa3M54o424VmYzSu47P757VBBxW61AidN_UEmkYZyS50saJ_w91qYsVDgtyccJc
Message-ID: <CAP6Zq1g44enfmWf4H68j10ir3DnUepyBNM0OJFoUzH44w8STKg@mail.gmail.com>
Subject: Re: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	stable@vger.kernel.org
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
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
>
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
>
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index f41fe7587f81..c8686bbd10f2 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         struct npcm7xx_pwm_fan_data *data;
>         struct resource *res;
>         struct device *hwmon;
> -       char name[20];
>         u32 output_freq;
>         int ret;
>         u32 i;
> @@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         }
>
>         for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
> +               const char *name;
> +
>                 spin_lock_init(&data->fan_lock[i]);
>
>                 data->fan_irq[i] = platform_get_irq(pdev, i);
>                 if (data->fan_irq[i] < 0)
>                         return data->fan_irq[i];
>
> -               sprintf(name, "NPCM7XX-FAN-MD%d", i);
> +               name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
> +               if (!name)
> +                       return -ENOMEM;
> +
>                 ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
>                                        0, name, (void *)data);
>                 if (ret)

Thanks,

Tomer

