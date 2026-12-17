Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC6606A329
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 07:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=axNuzvbW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqjmZ4kQqz3bbY;
	Thu, 17 Dec 2026 18:57:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:30::8"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797494222;
	cv=none; b=FkQQYTpAh1ZPVd2+E5/OaV/lZk9o3c9snsh57GIzBgerEpVDx0V9i+J4ZLLepoJSBv1RNk96yPStfnEyYNUqFpPti7cOtjWAzgNBfxzY6dR8iNn8nItgJtI5NlGT2TfVjpo7UIwidVZxWZYgLsULugubWXgqShRNtqiLw60p++IHldtlkifEGE8WorBfNiasGa6+XMr3nLQcLgcfQRuVpdfnVwUo1+CnJztoO4yWkMSjz/OoN0BrCXWAUG25uyVuFaKY3hG8jjY0AS1UntMo+KCIMa3chhaP81yrVSEgaLN7r6lK5HbqoTCDEkV+nsaJ49AY7I98H/TMTFYyrWeoow==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797494222; c=relaxed/relaxed;
	bh=lkFxoLFf1U+oL5StDHnN++WXL1wFG/bGnPRSFkAN7ss=;
	h=Message-ID:Date:MIME-Version:To:From:Subject:Content-Type; b=IsmjZR+KhMnjz0TMQ2fkI+4HmwfWleeuEzkqEUih/hKey22fZWhwqu45aUWe3+DeCVQ3e562RyngRwSFmw07M08sxVv1t0/c76B9liUWipp8nLipBJVSwVL2gxKu220y3LnsfH5R2myiBStifOeXnEFnNCPnYAZZ3QrPT7XhMzNf4juHynkp9S6vjfmzg/0vlDjWskHInlVqXpZKYJRg9htElNox006pIaMdRyQJEyE+y0aRgXsjIYU1yJcwjwcfUsRbYvvy6NtYsF0L9M36KBK3EVOC1lQM6HDOSkFEJSXSWYRbDgDVzLrGIdaEVa2nxE/IKAoxRaHGk/jxK8Uwxw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=axNuzvbW; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:30::8; helo=mail-wr2-x08.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=axNuzvbW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:30::8; helo=mail-wr2-x08.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wr2-x08.google.com (mail-wr2-x08.google.com [IPv6:2a00:1450:4864:30::8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqjmX2dSXz3bZR
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 18:56:59 +1100 (AEDT)
Received: by mail-wr2-x08.google.com with SMTP id ffacd0b85a97d-4a4afca056bso190568f8f.0
        for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 23:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797494215; x=1798099015; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lkFxoLFf1U+oL5StDHnN++WXL1wFG/bGnPRSFkAN7ss=;
        b=axNuzvbWSZlFhIpB0v4n/MlhXmYdOjX/3hSvxiKAanfmF6YSIxKH6+u4xIYElPME2X
         Rk3HXmrNqHWzt9Jzg1adgM/itx9y5vVeW0hr7FwtFtaNFVKE6GmN0XwG1xXeq6+vFIKd
         qvBu0ELzrjZhfGI6KCO7Jm88T9m8kckn8GFDFUvb6nPT7JEUPmVNI6h1Z35emoKRUqof
         YtRauhK58eliFfvqdmxu3XLd4+KQ6FXQsfNkWJzhsO195zPbJd5DzIWp1X+3CZ2zgX1a
         z+fzzWhsv5m8hnKF/61zi0NIMThbB+XFHQQ+fWy+8rtUwXcQf8rETPWL6NkecwFVJ1eu
         sl8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494215; x=1798099015;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkFxoLFf1U+oL5StDHnN++WXL1wFG/bGnPRSFkAN7ss=;
        b=PHUPzVbumDe2jXMUMH0Gc6nLRatSnFUNLDQkUonVbNFSZzUIxiLXtFGA+NeqNa84On
         iZCG3u1XeSgqlVQ+Q7ilb71o0yYXj4J1yED+lxsrckX6Bp0d2nmPevpaMWO8qbtbJKDP
         XRDv33S2kDl/VKvsu3Hqece5ewb37IMi65li1du3yX071XNYa6Al9Ut497A8l4jsoeNU
         R1kbgN5g3/sTyvdL/fZhRf7vkLzGQ0ZG4wgiGcdv4AYw04Z6mYxURPIXWBwf6VxQUD7m
         ZRgveRxaRvFXfbvHXyvYSWRcYTIiX19ubnnmgVFd7WT/jNV5C+Jv3h54QCajybEN+pYO
         XHbA==
X-Gm-Message-State: AB4q+uExKUZl2UNfYTzYWioZaggbgcVu0qVmj6fq0uE1+4RX3XcdjDKv
	JxL6I/YXXP87lwa6psX7U5JFTP/lFes8B3H3NEKkYd10F41YiEQcPMWpLo7BItf/MqBnjjqiP5W
	bu9Gsnod09FN4
X-Gm-Gg: AZFdTZdo3yf6ASjEfIQxQ14F055luf4QVib4mh9UwUbiqa94JMBZ1VM7FoJYCtmErp5
	VKwRqRI1f3AXiEm9qj8F4hjx5xukyglougRlgjHCExu0sFKtqAa68iaM9APnd4LyFRbIplOtjKY
	eKrrULgKJEnUe9JucvEKn090Cu97Js2qhYNmPBnPA6T95vwi9Mc0C7PquzxUW3nDHvBBnWlvUkp
	KGh94LOF+zuT1ySfV/ePZliAGLs8lDtVjLpDgbI7oOgyu88PF3ku8qzzYXjTJbu+U6+h7gRo/QP
	pGKSwENQHc5S4Qnm4jTPhZ4UN6zykGap2wNgfaQQJm5S4LIcNiFnTJQ6/YZTkLpWSAN+ZPY9RK7
	CHER6IJNKb8J/vuIZIM70MbfOnkLuhCvTPYTb8JyXAEJuitRfILMyFN9AajsjV58gJdREHpAcGo
	hZ0uayuEC222jkeOI8d+1OKc07A1qKSm+tePLECWJLManvwUbGEuih3osIyao95EGT5B5OEdY6Z
	w1iUEMk7P0dvRzBJAvx3W1OifdRRp26CYsAk0O/hnJL3CttS6+ekNGvfty5EDOiO7Z2K0w1D+sg
	RUskQ7cGST0MCZDO6djJfLjvvigJymNaKD1HRYnAcTvjW9W8P0b26MbX2Egoe56TyS5NQ04rVg2
	8Cp3xsimhFapXCjGdFzz86Vu9P04tgqhzhz3Gfu+KvMIgU5XkkD4befGmy+tEx+rzI1g/8NFY8N
	2BHL27QZYqMuo5VmA=
X-Received: by 2002:a5d:5d82:0:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4ec1f1aa4cfmr1849898f8f.39.1797494215087;
        Wed, 16 Dec 2026 23:56:55 -0800 (PST)
Received: from ?IPV6:2003:e6:6714:e500:cb5f:91bd:76cb:96be? (p200300e66714e500cb5f91bd76cb96be.dip0.t-ipconnect.de. [2003:e6:6714:e500:cb5f:91bd:76cb:96be])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm11782886f8f.36.2026.12.16.23.56.54
        for <openbmc@lists.ozlabs.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:56:54 -0800 (PST)
Message-ID: <9728167a-2953-42cf-8e20-446cd6d99c23@9elements.com>
Date: Thu, 17 Dec 2026 08:56:53 +0100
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
Content-Language: en-US
To: "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
From: Tan Siewert <tan.siewert@9elements.com>
Subject: Experimental openbmc/linux dev-7.3 is ready for testing
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

In preparation for the next LTS kernel I've pushed an experimental 
dev-7.3 branch to openbmc/linux.

I'd ask you to test it on your platforms and report any issues you find.
You can pull the draft recipe change that bumps the kernel to v7.3.9 and 
its commit hash (ASPEED [0] or Nuvoton [1]). If you have a 32MB platform 
then it might not build yet.

Some boilerplate:

     Patches that got dropped since openbmc/dev-6.18 because they were 
merged in upstream:

     Andy Chung (3):
           dt-bindings: Add vendor prefix for Kandou
           dt-bindings: trivial-devices: Add Kandou KB9002
           hwmon: (kb9002) Add driver for Kandou KB9002 retimer

     Chin-Ting Kuo (1):
           spi: aspeed: Force default address decoding range assignment 
for each CS

     Colin Huang (3):
           dt-bindings: trivial-devices: Add Delta E50SN12051
           hwmon: (pmbus) add support for Delta E50SN12051
           dt-bindings: trivial-devices: Add Delta Q54SN120A1 and Q54SW120A7

     Cosmo Chou (2):
           dt-bindings: trivial-devices: add mps,mp9945
           hwmon: (pmbus) add driver for MPS MP9945

     Ryan Chen (3):
           clk: aspeed: Move the existing ASPEED clk drivers into aspeed 
subdirectory.
           dt-bindings: interrupt-controller: Describe AST2700-A2 
hardware instead of A0
           irqchip/aspeed-intc: Remove AST2700-A0 support

     Vladimir Moravcevic (1):
           MAINTAINERS: Add entries for the Axiado SPI DB controller

     Wensheng Wang (1):
           dt-bindings: hwmon: Add MPS mp2869,mp29608,mp29612,mp29816 
and mp29502

     Yuxi Wang (1):
           hwmon: (pmbus) Add mp5926 driver

     Changed:
           7b25f6a6a45f -> 8944b85e6b5f pmbus (max31785): Add support 
for devicetree configuration
           8d70493567a0 -> 1ed7400d21e1 clk: ast2600: enable BCLK for 
PCI/PCIe bus always
           e5397a5603a6 -> 69f865850906 ARM: soc: aspeed: Add secure 
boot controller support
           38ea759f68f7 -> d5b28744b7e0 dt-bindings: trivial-devices: 
Add Atmel AT30TSE004A serial eeprom
           626af7fa52cc -> 14c405375b51 eeprom: ee1004: Add OF matching 
support
           a317ce6eacd5 -> e834b876e9e3 leds: Ensure hardware blinking 
turns off when requested
           1d84d8317657 -> 933d14be2750 ARM: dts: aspeed: Rainier: Add 
fan controller properties
           0f35a4c7a349 -> 5da6124e784b ARM: dts: aspeed: Everest: Add 
fan controller properties
           15e9d5ea0482 -> fe692c9bb251 ARM: dts: aspeed: Bonnell: Add 
fan controller properties
           73f80fe2b477 -> 4ee5ca80f997 dt-bindings: trivial-devices: 
add isil,isl69260
           2fb3b37fece1 -> a725875a9fa6 soc: aspeed: Add XDMA Engine Driver
           9bac8f5cd5c1 -> bd17afe08596 dt-bindings: mfd: syscon: add 
aspeed,ast2600-i3c-global compatible
           734a09308491 -> 7bfdb32a2948 eeprom: ee1004: Fix build error
           c861c26fa4ad -> 0181f581d633 dt-bindings: hwmon: 
pmbus/isl68137: Add Renesas RAA229639 and RAA229640
           6a5ed8782096 -> b7bf062bb060 hwmon: (pmbus/isl68137) Add 
Renesas RAA229639 and RAA229640
           a70cfd82de22 -> 6c9f9b25004e hwmon: (pmbus/tda38740) Add 
driver for Infineon TDA38740/TDA38725

     Dropped:
       72bb68e3a40c Revert "mtd: spi-nor: macronix: Drop the redundant 
flash info fields"

Cheers,
Tan

[0] https://gerrit.openbmc.org/c/openbmc/openbmc/+/98547
[1] https://gerrit.openbmc.org/c/openbmc/openbmc/+/98548

