Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EF9606A31D
	for <openbmc@archiver.kernel.org>; Tue, 15 Dec 2026 05:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMs9Ila2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpR1l0yndz30RN;
	Tue, 15 Dec 2026 16:48:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797313738;
	cv=none; b=HPmdKg3ZK2oujr5izaYoCRfxcWGqZo0BPbu46Kbq8S+gNBJun3lLi59mP29RzBeD8LOf2EKdvPlRlEJeFV3868fi6nZRPycBCOu7vUDwshEieZIh46Ky+2AC4OCEAoGUgyMjCJw+YCXYQeqz/w4lsCYJxSaBytZM/p7+Bp+fDZDEsNrohRzyCKBka2jfPLU/+WnAO1cUdkUbCXeUeFAiyj1kckq/DRLoJzEnI9RfLW0T/cGtu3eCCzaZ+wWC4GMnkmlwsc6egawPclviUyemOUNQnuefX8udd/jHbMLI27CCx8lPN4QUY8KWXgH7Mal/s478srutgPNt80UeMXAUVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797313738; c=relaxed/relaxed;
	bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=hIowkinHpvQ3Be14mczPZPPLtNq4k74RiZ7wUigKUPSfkB0Wn5WeNAqX9EohAUWAv671BN67m71we9ibNLM6+eQMWxPDXPFw1mEOgy2XltnlhwX8a0yhy5LNuBh9d+MOwzEsYhdlZvR37/IK7IM5y7n+wsrM7YqDDl/uuFgwgfFpiffcXD+C6IrIPBuoekOdOFhTjyuZ+ELsjN81zadTedB/9rB5VT9bIeU+6OURuX1C6kNqIYnFlpnRGATLlfSPbOWZKnwqkFb3sWMXeUMZC1fsjEaEpakQ3I1xO68jobzpi/1tQgzfhKIezDbml1PVmIfLW8C2ZJQesJpqGRNdow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMs9Ila2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMs9Ila2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpR1j20Q3z2y2b
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 16:48:56 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b402824d07so205149a91.1
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 21:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313734; x=1797918534; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=gMs9Ila2hhVU5io6ctpLrJuh4lijkFHuqcb8N/ZKABWVAhXcF3ZwMHNm3t+4l9VBGS
         OcPCsFYPbxt1Oq2VoBQB5biRjwR7bSHEPeTFCypCmEQadlRH2iAisEXlRVT7TBHq+l35
         L7k55K39Pmq+OIdglOuGuQ+oApplKivNgbZkCkoanHGUBLvyniaWtYkQXl5RW1kIPuBF
         0Q3xaMa9M0vu8yLnR6AoOzdey3b3oVsXpBG0l0Gcv8/87CWkK9fIs1HgfIab69uGpS3N
         ecZH4jFBMNGXRQfNV/vSeY65HzvjDvUnfc8J2V9a457CS5B0sf1iIgfqHRtBxARepYml
         5URw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313734; x=1797918534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=WrnYOYE07aOMWHAfkicKoZY12jOYHRxgtXvMGiuEIGpNTbr7WcRPV6TlI/guHmM0vO
         CImV7RhjzAYVKsqjdj0Z6voc3v/Ptay3tcU4XKANr6+MG4kkybLtcPm1peSQpWseIn3Y
         3myF92fS94iXhANPBEZGwvu79kfjgJFssjQ767G/tRuitL8HxGA+EwNnyZ6y8pcgAjH1
         wIBKNNm7jIIlkK3XwaVAN8lM3SvURP437ZBs1FEMVqv7KexJw3E0MsSVM5JqyHYZWtCQ
         MdBr3mZvkimhUxC89fzeuUQQV5cyoQ/NgGLa7fpwHFbZxgk0vaZfOwgmSjYOkL5A4E1s
         p1nQ==
X-Forwarded-Encrypted: i=1; AL+hErH5qsNMukWnf1lt8DVHnOLw3m576LR/eSk/h7MfqiJI0Fbs6WVWfHmytmQnn9Pf4wbVU5N5fHAQ@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGenfm08wPu77UcLedH/GJXpxsoBYiys2IJNHkvoKTNYhjR7Ile
	6ZdVhR/tPuYscOAnpxHSvQReyNL3jRmg+51U2Mb+6Ejk+0IioFHe45zh
X-Gm-Gg: AZFdTZeH5eQochNII2HstTyM0VdFlyMWe7i2YlPKh93FvFV4hC4uAsSsQwWonxhtkRz
	fIfs6mT/2oRp/vbNFR0/yXKg/jbny4yk3lv+0r5maRy1iX9dQjINqkHTygQrAlIUZGvmn6JuCU1
	X07qGZfyyrSl2AtKb0Ij9WvyK6fGmwFjvRdcuMPOrSrlxsHGEZxLaXxbyd3VJWfbnuxIzipTqDD
	VdkgtvxttFTjKvhFoJy4fxZd8N0ndD+CqtOu69s0m15sTHdZ6LINInKpOmYYzK4u0h6RUeFK+GF
	yQS88pepUpuRJn+1Rapw5PoIEr3NKODGzYjBPyaNsApZTaySyy7WNOkq3zQPNr3KRd5MOWJul15
	r3YUD9IcEXnTxjD6UMqmwhH/ThVDGjbyoN3qGNBZcReHeI8Ehlnix6OO8vPzb2iSYk/xqy1C7sK
	4hXTgor65w6yFzUKjbVPZcPnrm/cw/tVYuWEPT/A5bbgzWX+6wU78VCWFs81WoQ6X2de/CnyUL1
	gKxgDzpFy0p7aXfjad1KVX5WSV9QKs8IoROWqhLSC+3rDgVDoasC9RCkm59R2jzTr7VpCI85++m
	M1JhS0XI7eb8HzsE1GcNKJHFIOXjT4SQ+623nbrXj/Qm/KNmbWiiVWEFVf8H2gzlq/G9YO2g9rA
	3UoUWDIYU5oljH99bpl+2xZJ7sWtRSTw=
X-Received: by 2002:a17:90b:1dc1:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b931377806mr1244302a91.65.1797313734016;
        Mon, 14 Dec 2026 21:48:54 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1487343a91.17.2026.12.14.21.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:48:53 -0800 (PST)
Message-ID: <eccdeb0a-bf8f-4320-aa4f-80c1653ba03c@gmail.com>
Date: Tue, 15 Dec 2026 13:48:48 +0800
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
Subject: Re: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 stable@vger.kernel.org
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
>   3 files changed, 14 insertions(+), 1 deletion(-)
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang


