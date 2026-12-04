Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BCA606A32C
	for <openbmc@archiver.kernel.org>; Fri,  4 Dec 2026 01:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgZDt3H2pz2yD3;
	Fri, 04 Dec 2026 12:49:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796348990;
	cv=none; b=SdfM0NCmgc8i5TwEhkCpR0dUF20R3xNjGd5bOV7yHEW0uz6WxOemnK1rLlD/g8suWw5Im2juEVX4M4bf17sR1UG2ma+XtDjRAKRSKA1ZTiS1Sq9+98Cotb2uSmtApgkonU4ZEdvcmF+8jwRJzjGWG83uv+pwu7M33G7F0TUNHCiQpExT01nP0SkNtR6Xh1McO/gziQn7KTMy4fSNMFWBTgsQP9heg0vDNSmFbmK7/9SsN2kJ0cO7oTZG/V3Qx/s/ASHEFoiaeCMMCQU+Pj5MD0QPvkxZNryLvWi5XrTQH8Hx2NXyEvou/OwD5mQrs8vNVLXS2J7hKuIgbItSUvzdxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796348990; c=relaxed/relaxed;
	bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=ELHHdygtiXv7V5wJ+Yt8ougAP0Gfa1XOXpGTP9iWeUNKbS0JpV0rG84srhpouyFXf9hzZQsEGoaQrlonHPoyH+Ud087TB5otr7w1fJbeqjO2hkO7Dvm3bZVJltH8UZhs2ntZhKlqoeITnu5O3A6UHMuPBRkn6lIc16n79UXuJQSc+r5TAMgP3kqj993Gc9Bj5i7FVVTqjDezVEGm16R3XdNhYFuGA3mfdOIF7/oCi8517uARAIpMpHiRM2ej8KvFg0XJDrT2E+PuOQpuKgnkQknYZ9Cd3fpMkley2KB7kt4X3w9GZgzzdOAQoHR3B0f7SYR0iKNcS3wj4KR1M9NS1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgZDs3J0zz2xjM
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 12:49:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796348988;
	bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AHLS7UCZI40r4docZuwTQp5zjbY9Hz/xJQ+GzbarYpDW2HO3t9c4g9zMJVRI/XiqY
	 OLEOmf6ZsIk97jyLhOg9jbJGW4+ffPNjVxLg0scjsTUmIy3CORYf6vkv9Mj7XcsT4i
	 lM3Yx+Rbl3V/leUkkO3u3Lu0WZctYEcrgyml5hpbFsln/PyeMLQwLfKLt3dToP700M
	 +Mq+W5FTis5a4fBjmo05axmvbchf3D7MYWQgRUF+EqZscYrzg7ZWLMi1vGEqNhSGKq
	 rG4+5L3NO2C08T/HNuy5W/8QlvWE9rH2BVdYgw+rAbFIKaP+PsvJMHUXcB4bOZLV2k
	 HKHeRm7KA+G6A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 2598D60284;
	Fri,  4 Dec 2026 09:49:47 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tomer Maimon <tmaimon77@gmail.com>, 
 Arnd Bergmann <arnd@arndb.de>, 
 "William A. Kennington III" <william@wkennington.com>
Cc: Iwona Winiarska <iwona.winiarska@intel.com>, devicetree@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261128025219.2679805-1-william@wkennington.com>
References: <20261128025219.2679805-1-william@wkennington.com>
Subject: Re: [PATCH 0/2] ARM: dts: nuvoton: npcm7xx: Fix PECI reg offset
 and wire watchdog sysgcr
Message-Id: <179634898703.1989206.17045475804096717927.b4-ty@b4>
Date: Fri, 04 Dec 2026 12:19:47 +1030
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 02:52:17 +0000, William A. Kennington III wrote:
> Two fixes for nuvoton-common-npcm7xx.dtsi found while bringing up Linux
> 7.3 on an NPCM730 BMC:
> 
> 1. The peci node under /ahb/apb uses an absolute address (0xf0100000)
>    instead of an APB-relative offset (0x100000), failing address
>    translation and causing peci-npcm to fail probe with -EINVAL.
> 2. watchdog0..2 omit nuvoton,sysgcr = <&gcr>, causing npcm_wdt to warn
>    that reset status is not supported since commit 7762911c0d8c.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


