Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B01606A31A
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 23:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyf7qFWS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlpDN3htbz2yf5;
	Fri, 11 Dec 2026 10:04:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881688;
	cv=none; b=i/f/BkmYmM/BO1cKLdwMWFANYfblhLGuUZDu3aGY4aQI2MkiJ0/QiZa+FXaFC7HeAYBBLqx54UoyNioP4Y+VvWVNQK3ILbEeApRSwLsxf2QMFf71OP8kUSzVwTRctjbH2oRsCOipKP7018KuU+GHbQIWGlRYoD/PH3CcB9uxGbRbHNPjmS2qybHxA9apmG2kb5qBqu0tbgzynBXi76Grd6BVnKWpW7Q9GJQ2FJLy7xyapRpfPitA7pJ3BasnXCI+7m/Uv/i02Ex4/I/6n7ZS7hdA81S4wP9LmB3RwqVcLFTfkCNfYo8qUXmJ5aXgBF9LvziwA5UtQ30C+PwT3PvzVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881688; c=relaxed/relaxed;
	bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=SCkuaEdOuSPG9j/6h5OhalCMIu1jecnHi2rWKComntADETSi5TT5qSXZxKuE5czSNLYjv8vr5VDjecYrA10FeMAK6oEkTzBxinyls9cU6NzKtgdKBa+aDHpk9gtRjAZC9I2Upz0SnlsioLOquxXGK2U1YE+rB8bDw8k4K+mgGhtl/DgW309Nt4OS/MrSAoRxVbpb/WD0PaD++gsOo+ltdLiGVPsGWJsSxAuPWGfQtkB5CJ0eWziwQg+Avq9os9v8mqJg8jP1fIWltBspBmcZtRlceQm1HVuyuKmrbQViPDmxapK7BMb0gjgt2aAMQwsW5tUURTpm+oS3vdNs/IoNbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyf7qFWS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyf7qFWS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMF33vLZz2xfX
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 16:48:07 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f04e3bf46dso2759465ad.2
        for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 21:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881685; x=1797486485; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=iyf7qFWS0rbAMREhPZPXfayTAhoMMAT05OcTNnEJ4P7zG5LrLhmkR7WQ8v9dCGiMA+
         91Z00woR+oR+UXJ2+y18A7O/V8DPg9FmmLEnOKZE7YFtSlJKBIoL8egds4TZiRtnzIIM
         4YpuTMsOg6IuJOkm/4mokc9CwnDDA9JVoHUFcufysMBlQJwvzSmtgcWC97zEzKFJjz9U
         AvDtAUjHqoTjH7j/RK1vKYGvqV9jHdpq7SHTP3QVDi8+c+FWYqRGKF+9PFa64H7trIKu
         a6GU6a1yBLKRjflGuUtAmUz6fVWPJvjCcW3L1ORUAhjAGNbXvQqCa4wEPOTdyUvPULQV
         7g/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881685; x=1797486485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=0QtIvcxhNSBWxw+pTby593vmd9ovPv0KYqVXP0Jgx3xuOMeLaKI89mT17WvGXnNiYB
         ekWlrseN5ZZfmH0S8kFmsBsc5D3IsKPhQioCuD9/m/XNxZmDmpauRa37AkC8hDX6PsYm
         ZWnUfXhFdaH8K1Y6NUht/mNi1vjXAS0aLNfNM7WnBqT4+A1FyuUYwoibhzYovAF9IIbN
         JknpH/aJj0IOarFcCQH0P8GJBLyTifGuYRGEp8UNzmULu+OU8e6TxpXnzDqZaRMaW2fd
         PQtRuCNhKJMDexrPxsoH7Ql9F2Xlu5o/yl9KMgh0z0fRRW4BpuRs+4/xJJ2nSQp0v4Uz
         EA1Q==
X-Forwarded-Encrypted: i=1; AL+hErHGoA1KHM28uU4Xoc/T121DzJopq/MHPYhFxHTMmp58m2vB8rML7bSXV1rkbZLT08LFWxaI5TWC@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEH46yT1H9YD9VlduEQE+JQqxSfxFPdvBlxq5UE0v8pMJSWB/eA
	3waFwPZaKZycgHf+4R6VU45cCBP1V0iasicmC6KKL5LUu7P0A962jwa1
X-Gm-Gg: AZFdTZcuCtxbpAd5F5hYB5F1vKhV1mkvC5xWN94LNPUNkhJ8H2xsJgFEsk12sjX1YPU
	HLnbl5DeOY8karB5DzOWBMmODBvRmtbCFAhoBbSB/2vnQNdlYz4mcHN74klbNJNneT0eqAAnunl
	h7AGWmR6KhOWFbKl/Ks3DNRLXIMtDu6jgn0vzEq6G/yL2VGVqGkru0wVgEhHFHt5qEcmmWqkxj7
	M90X7FUdRJ446Z7Jdk7OwGRadLU/IRsCSwDWJyuoiA4QkchPguyV/01zfhRr5PW5YOzNdMuVo8x
	mWG0NmJVorFvIQ88/i7dQlcQqNKvCmD05IgJW4ec4TxNQKMht6JXIV8nUsq5jQi1RV9g0Mgqt/N
	ZdQfAqHV/7uqxY1nrUukv9IS0OQNvANt/lcZ4zcUPARqCW/ih/3gVWgqRP36Ad0dZE5fbKenDIO
	Mnz7S3qcNlaU1XPj1QZ3r2//k/ljbwRLHdLu3TOml2kHR8yMdD8KE4S2EVXTP1/cIpGJJpHTSon
	QhGMRt15+sYqanHEdOcCB/YAo3Arr/vZOIcLZAbRtItnVgZkUULsOC0pXhplksgy25eHJnWBUDV
	TEiMLvfwknfUPl2g1Xz07N5yULTGOpHP4DzKofb4Arh1K0PJzyHdP3GeWmGJrepAdIV+WOxr2pF
	LhqJ6iKjdoXI=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr52645095ad.43.1796881684734;
        Wed, 09 Dec 2026 21:48:04 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm31014625ad.74.2026.12.09.21.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:48:03 -0800 (PST)
Message-ID: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
Date: Thu, 10 Dec 2026 13:47:56 +0800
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
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Andrew Jeffery 於 2026/12/10 上午 07:02 寫道:
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
>
>
> On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
>> I am in possession of an MA35D1 NuMaker board. The SPI controller has
>> been contributed, but:
>> 1- it lacks a DT description
>> 2- it does not work with current clock driver
>>     [fixed]
>> 3- it can be improved
>>     [done]
>>
>> This series is addressing #1.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>> Changes in v3:
>> - No change, just resending the DT bits alone since the clock bits have
>>    been applied.
>> - Link to v2: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835527288%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=1fGPcjQdIdzUiFA8aY%2BFLuwjAW6MLpyVrw6SQ%2BsS%2B8I%3D&reserved=0
>>
>> Changes in v2:
>> - Edit the binding file to mention the new compatible.
>> - Add a model and a compatible for that board.
>> - Link to v1: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835542979%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=%2FIhVZ7TNgfLUueLPN3mBU93g2SC3FyXatmiBLnepG90%3D&reserved=0
>>
>> ---
>> Miquel Raynal (5):
>>        dt-bindings: nuvoton: Add NuMaker compatible
>>        arm64: dts: nuvoton: Add QSPI0 node
>>        arm64: dts: nuvoton: Add NuMaker board
>>        arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
>>        arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
> I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
> already provided tags for them. I've conservatively not applied 4 and 5
> for the moment, pending Jacky's review, though I have no concern with
> them myself.
>
> Thanks,
>
> Andrew

Hi Andrew and Miquel,

Andrew, thanks for picking up patches 1–3. Miquel, thanks for adding 
NuMaker support
and for working through the MA35D1 clock fixes.I appreciate the work 
you've put into
improving the platform.

I agree there's no need to respin just for the Fixes tag in patch 5.

I noticed one issue with the ordering of patches 4 and 5. With the 
updated clock driver
in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered 
clock name
"clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that 
output name
before patch 5 adds clock-names, so hxt_gate can be left without a 
parent at the
intermediate commit.

I'd suggest dropping patch 4 and applying patch 5 while keeping 
clock-output-names = "clk_hxt".
The controller can still find the crystal through its named "hxt" input; 
the output name doesn't
need to change.

Miquel, if you're fine with that, and Andrew, if you're happy to make 
the small adjustment
when applying patch 5, I'm happy for it to go in that way without a respin.

Thanks again,

Best regards,
Jacky Huang





