Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952B7606A333
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=gCPGasPb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtP9R1KC4z3c2F;
	Tue, 22 Dec 2026 03:39:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797871162;
	cv=none; b=bashGWRd63FjEIxe68FjFg2EXZYgEwTfCCer8LcQGCalou42tmnCffcIzcUa8X0HMEknGGfV58kL+ZAJXm2I/W+jp5epsIJNZqE+YabPJ5ebY6JOmWM/YyOe4iV2YFz8HwRIXs+4R57nYr5ZOc8L/gTpx50qCB3PrVJ05sA2B0s1UVFtDi3/j1S4Et9QatJOPYmBaUh95SyOkLBlEQmJVB97fpwQFAQ/GhkmxREZsk2OX1AOt9rlNfBJKvie8pydhDqG46RWjJRBunq/2S0x+7ursuRGbzdGXl6tz+9bqlpyykBn1rnlKhz2WYEVGKmc5uUFGAa+pCsJteYqeP9Rtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797871162; c=relaxed/relaxed;
	bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ZIHg6XpfgO2k6s4JBcm7fU5ZrETPCQQHCxoWRa4TPvwOSqTUaiaixzep4npOnqHtvM17szmCN3KLYMA5JxRNDynzSIb3EFTE+tIr5nz+5sQOdwLd6H6d9jOq3/uBmK3MlFwM9toJc8wikt4OW6EmnjRJ5EXZ8bl4s4fGaDwMil1hKWUxLwZBMHP3K683F5uwfL5Wefaxh5Ni8fX+CpZIkKNGIs3DgK4ClPvGphmEqUhTTFSczQtKZ60QLwGgqTwdu4Jm4t/8oSjfvCC+iavlQSZAEQguS6PM5dzQGnNXX343hEgOsox3LLl4bi0ys0O1e5LZuOMqHBF3fyL+4ypFUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=gCPGasPb; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=gCPGasPb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtP9P2bHDz3bcy
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 03:39:19 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13525015e9.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 08:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797871155; x=1798475955; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
        b=gCPGasPb+3XpEWqOaCa/m3CUMxPJtwRdF7tuQrMHaRLJ2v9WDEuaDVVqAdL2znFzlf
         OL5vvFzz+gmTf4nW4BQa3N+Fw51yGqQ4qcbXe3YA7DPvfED9oFXe1/dHX42IPQg5MMxN
         4bSIrQQvVatVOiAk14sboJ9EXcrbkfk63MUdq/e6nFznGKQvBpxOrzCcG8syCCAHdfuC
         IFT6UauOsHIbkgPg37EURroYa0IzySANqCnONc/gWdIMvYbXnRPew59otD4iOa3SDwF1
         A1hQf40I6WYL/oi3NIzsOzbNMA1yMK0Ws/LpO01raNRLSwPEtbyt+GUYthf39ZUMlxf+
         l35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871155; x=1798475955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
        b=mAC1BBDOlA+MRGnCaudkgLPx3ZyUrrxjkKtzzjLeivrWWWb9iNXyCMuaprC4882pEk
         R+PqGKtlEwxTKpljSnTxtCCovyKmCLKEV36CZTU9NdBOcjouHw7ngt1M7UjtOxIlU2EB
         8fzkJgBKIExlhBKFHcU3KHjFHyPgVzkkm8HccAqhoOfX184p4U0wTCRT2cd7U8xVyHdG
         6IxRfazU9Kvw02iYwauRkPoepKazhIVVeTeVQelg+dXxcdipOVvITfb735C6MlMQGRUE
         hEItRSsMrmCYmB+gaPOME0Q8YuLPLEsY6WKRwir4lDsbIvAab4dYjXzZBL7gCNtIiMlY
         K3DQ==
X-Forwarded-Encrypted: i=1; AL+hErHOvRn0C57QqKz8mGBvbFlwqR2i92wGY3dozpANVZ1EzHVP8asS86FCeLbJcZ5aP321uvSUFoLt@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH7cZ8vv7J7gV/ENaGWotAQbJrZTb7VGxWeR9jqnA3vf3tXWPh7
	EHUfHSJ0e9tq8/HznV2oA7OPqazS9WihCRz3STslYE2VizcBBYGanMcBI7krxkJCFUg=
X-Gm-Gg: AZFdTZcRPiqJRqJDxEbNQZ5pqsH195MThAJKy0jWaVdxlSWlcvVcAS0QSn9XacpBCgP
	xj59fOh1700Q9YCgA6Pg6wg4mF0NNOtiqH6NcIvDyal0xbti5MNVCWAeF6D9lli8k5wUnrDrRps
	N217BQ7I1KY20ykn740geFfez8r3gFLByEAXIgGnpW8Egfm6+VJzeeRJHymJp/0tgAsmEWTShWf
	SxGFuv61W75zfiJQ1naM+In7RoGPjUPRRptXBmmPsRY0WVm3NO2iG91H3LaOtP83mRpoIgNfWC/
	IKRVvUrcxJyHR4xr7oA4U2/LCq9dWMw7EHha81fUX9Re1YCbhVdf8ZAG9X7hmNYvQxzeHQUXK4v
	YMVZIvBnSHY7ZnfI30yx6X7tvGTyp0uTCeGjhNcZbwIZ+npk3lNhptHRGvKnsfuhLXCtrG/qt/h
	OjDYv3OsJrs8APcF2gobwsOK5S/YEw8OiXVsxMKxoMPpE93eqIz5i7EK/CxKD28DheYiklkSN3f
	hPzKYoK7M5phstXUNv70amOwg5vatOpVuKuoMPS6U15/2jQ+4vWGiNgm8B23281V8Y1MVskhucw
	qhZaL/HMbYme17WP2fj+prklLSbCCbTHq6kuQn+3RzeysXyXD8NFuC9zX3l+qKDrd1TUSYmSGbr
	DbbofBcuK73vVT0vUOyMXs32afA==
X-Received: by 2002:a05:600c:6291:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bdb26a5052mr135492005e9.0.1797871154881;
        Mon, 21 Dec 2026 08:39:14 -0800 (PST)
Received: from ?IPV6:2a01:599:842:afe7:c97:8f70:a802:7cab? ([2a01:599:842:afe7:c97:8f70:a802:7cab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff14707a8sm4968490f8f.41.2026.12.21.08.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 08:39:14 -0800 (PST)
Message-ID: <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Date: Mon, 21 Dec 2026 17:39:12 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: "William A. Kennington III" <william@wkennington.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, openbmc@lists.ozlabs.org,
 u-boot@lists.u-boot-project.org
References: <20261221080011.3505787-1-william@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <20261221080011.3505787-1-william@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

I reply as one of the owners of openbmc/u-boot.

On 12/21/26 9:00 AM, William A. Kennington III wrote:
> Hi Chia-Wei, Ryan, Joel, and Andrew,
> 
> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
> drivers are already upstream, but a few early init and SDRAM deltas are
> still only in the SDK tree:
> 
> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>       eMMC check before FMC50[1]).

I saw that myself while working on the AST2600 code. I do have a fix for 
it in my local branch but never pushed it. Given that there is a fix 
from ASPEED I'd rather like to have them to push it to u-boot.

>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M reset
>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>       write protection, and USB port B device mode/PHY clock).

Some of these like the A3 UART1 Routing erratum or disabling the debug 
paths for A1 and A2 should, IMO, not be in ASM code. I'll look into it 
and send appropriate fixes after the holidays.

> 
> 2. drivers/ram/aspeed/sdram_ast2600.c:
>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>       req_high_pri_ctrl, and regs->config).
>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.

For the future please also say from which tree you have the commit 
hashes. This email involves three trees (one of which I don't check 
regularly)...

(also, lol that there's an "aspeed,ast2600-sdram-edac" node but without 
a driver)

> 
> Are there plans to upstream any of these to mainline U-Boot? If not,
> would you be open to us helping upstream the fixes (either new patches
> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
> original authorship and Signed-off-by preserved)?

I don't know about ASPEED's plans, but from my side my team and I were 
looking into reworking the AST2500 and 2600 code and upstream it.
I can't say much about it yet because of time constraints.

Cheers,
Tan

(ps: I've replaced u-boot at lists dot denx dot de with the new list 
address)

