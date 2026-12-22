Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43971606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 14:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD+BpD4T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtyt320fzz2y2h;
	Wed, 23 Dec 2026 01:58:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797951482;
	cv=none; b=PcHO+FoqyACPNxGtyi6u3LgskdKwHjqPoVSZTjD1LlG22F+dRB52Ryogt3QK6pQtUQSuHELOQzL26L7OnFguoYayDl8aFn+5MJeJJYK4va7Rx5KydImdnjjiCYztqczQsIwJcZRFcuF60r4z4HtxYV8E9JzHctwVOzTcZiXvQawluHzRQFZEQ6iYipur1TUv2xDO+q7Dq14acu6xPpf0ZghL71sXmYdte+co9EMkYntrvfVvKRx4gYrBUeUUEOWg8MONg6beEW8E0m9srhFBknhyhgvRZ7nPjxzNMH9eI2TeQ+X7Uu68RvLh/JSdUGPcDc9pHH7ZN6DbXp6krXGZvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797951482; c=relaxed/relaxed;
	bh=FV5/6E3Hnro+RymNNKSYYlaJvNgAJGVH1Gt9gmV71lk=;
	h=Date:Content-Type:MIME-Version:From:Cc:To:In-Reply-To:References:
	 Message-Id:Subject; b=jvM2OA2xbr0NSC1yteD030OwREytehP3FjwMSzW856HI5wDqrlstdkAj3XGPAOAbGM1lbyjMVrEfbL8kvVRX11IvqVkKi7RAmf2PUPYaj9BDI0cChVgS8Xql63s8KzqiC5ey7WM4b7Q7gmKp7I7SJAAbTGKDb/rpwk7u9zwIHCVKnkw3q9WNv6WIn7MfnR3GUYaI3U41A4Vv1eqyNVx/dcYDiPeLsk/F4ptv5CaBtYbIeVBY2WeKeC4tyzvwkxAFvLHAeR4TFNbt/Bq19ff9pOfXH0d37Qs/G1c0WX2/YJlM+QPtCIDLRBvGFC7nknjqlm6pbZJmgfDIU4+IxizD2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD+BpD4T; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD+BpD4T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtyt159K4z2xdV
	for <openbmc@lists.ozlabs.org>; Wed, 23 Dec 2026 01:58:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7604E45076;
	Tue, 22 Dec 2026 14:57:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045C21F000DC;
	Tue, 22 Dec 2026 14:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951479;
	bh=FV5/6E3Hnro+RymNNKSYYlaJvNgAJGVH1Gt9gmV71lk=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=CD+BpD4TpRJbV07723Bp21X7t6ZFEot3DAts4nQ6ZBd+oriSj0KTXix6+bVLVFGS2
	 9ZPuenL5wvZSS3VQftghiIu7Q3p3IJ1gWMRi4OeV0RhqycPOmt3FSU8V4MU02yJWP6
	 jYMcH1hyMUPrVPJJvDICwbyH/6d5TX8jzunFdWfnZBQU7A7+qPY8r1w2p7ywtVhXiH
	 kwzjQ/cffSz9x4Iw4CUp+tatc7WJ7LI1tly5w7esU+Vzo4GDqoJEce5S3ukTqLt5Nr
	 7C5xl4fZ/4gzStLoJ0PL4yVvYCzB6bvNSv0vxX9catsBGDClnHm+P1BVUAScqFj5xH
	 RfDgMe08NESBA==
Date: Tue, 22 Dec 2026 08:57:57 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Nancy Yuen <yuenn@google.com>, Conor Dooley <conor+dt@kernel.org>, 
 Avi Fishman <avifishman70@gmail.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Tali Perry <tali.perry1@gmail.com>, Stanley Chu <yschu@nuvoton.com>, 
 linux-kernel@vger.kernel.org, Benjamin Fair <benjaminfair@google.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Jim Liu <JJLIU0@nuvoton.com>, 
 openbmc@lists.ozlabs.org, Tomer Maimon <tmaimon77@gmail.com>, 
 Patrick Venture <venture@google.com>, devicetree@vger.kernel.org, 
 =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
To: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>
References: <20261222101842.848164-1-william@wkennington.com>
Message-Id: <179795140022.22341.11180704615828232090.robh@kernel.org>
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 10:18:42 +0000, William A. Kennington III wrote:
> Headless NPCM8xx platforms that do not use BMC graphics need firmware
> (such as U-Boot) to lock the host-facing Graphics Core off via the GCR
> Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
> GFX_PLL as the pixel clock source.
> 
> The host-facing Graphics Core has no BMC platform device node in
> devicetree (nuvoton,npcm845-gfxi only describes the separate status
> snooping block used by VCD), and MDLR is a GCR register. Document a
> boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
> firmware build can serve both graphics-enabled and headless boards via
> their devicetrees.
> 
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Notes:
> - Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
>   GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
> - YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
>   (dt-validate is not installed on this host).
> 
>  .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dts:46.41-50.11: ERROR (duplicate_label): /example-1/system-controller@f0800000: Duplicate label 'gcr' on /example-1/system-controller@f0800000 and /example-0/syscon@800000
ERROR: Input tree has errors, aborting (use -f to force output)
make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dtb] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1711: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261222101842.848164-1-william@wkennington.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.


