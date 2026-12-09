Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F96B606A31D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 15:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl0dC51PMz2ySb;
	Thu, 10 Dec 2026 02:49:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796831359;
	cv=none; b=Ziy2ERb9EZl8N3H3aipEzTh+WbtI4RJ4jFRsGY7flbb17D8rHa+enLVbD+KG82tztfpXthDApMxJYjHQe1niF2/gWSFNng763fm2XPcH2UzXSH+eNyBZCbfCA1wBMkFgevE62MDhH+5EfOH7narK1fcARzrdgdNkZE2cillUNVvu1ybd/LntVTYBR3/W6PZ7NKlpDe9cti+tu8vpvf41xETi/61ZTTw0T8OZmuxsDe+5FKwVc4CC9hbgJ9cjPdM3PcZcR4hwgJxnzx7P9Wq58UEOiMxexio2V125hF/s5gKfuTuiPR7jQRBkHHfN5/kaDAAMm4rTLiJFLxMdaVKtJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796831359; c=relaxed/relaxed;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=oh3lXRfO8w0NiTQFtPgtV+9GeH/Rs8EkO2c/35p6C3Se9j4XR9hOtO4wn80pxo613an8gij+q8J/On5uZRSd5QEPFhkKcYm0/2aX+rI0r1YXZhFXmJdmpOeizz2/a96Xxs8Brm3Mkn39ffJ8FraHDz0Xc1nnaxa/zdI/m/UJstIzlhIP48f+Zigp8cW/WsJ26q1KzPyb+PHWa4WavdEssa3Fn31GE9UahD1Vg+TGBHhEvdShkVB9Duq4NaK4pfBkHK5WJv9yTJtpewkR6Sny+w1LZQuZubrkzA6nq2jtunvGRgyDRrGxy4IHCzNPIfTxKRGy7QHVF63Qa7BYLwGHEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl0dB419vz2xsW
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 02:49:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0CB04042F;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABB91F00936;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831355;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AfVfnoElbcho1SN1IePv2+z+yNhdC/S5fcdL48F1cKZZlgjyjo2EKdrnIT9jYebAU
	 DEnrz5VyidKUlnb2mnHDah+Nyd7P9RtU/4M76lGZL54K+7NOnlSp+eQlUNR2QrcB7h
	 nD142X+PvK+a2sgrkpHcG2xppQWjfNJlbNyV4wyp/ChqXBUhvBTPODr5kfDUvm/rm0
	 c6n/AMqmaE3BxwdAbC7h+eElp4sXuDOkT3EAJK5UlbYR4JPxv2rQlYCvaYqhGTqnHx
	 FmvcyvaGPzQ+94lWyikexFb9DjXHtqV4rkz5W7vdYQt/oIE3k98LW7Ow5NhSkwLe8y
	 PunRIdzsyrniA==
Date: Wed, 9 Dec 2026 09:49:13 -0600
From: Rob Herring <robh@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
Message-ID: <20261209154913.GA2774510-robh@kernel.org>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
 <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:57:57PM -0800, Swark Yang wrote:
> The Axiado AX3000 SoC integrates the Cadence I2C controller.
> Add a specific compatible string "axiado,ax3000-i2c" to support
> its hardware features, including SMBus Quick command capability.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Swark Yang <syang@axiado.com>
> ---
>  Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> index 4dc69d54f75d..a850b9e3e2cf 100644
> --- a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> +++ b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> @@ -18,6 +18,9 @@ properties:
>        - enum:
>            - cdns,i2c-r1p10 # cadence i2c controller version 1.0
>            - cdns,i2c-r1p14 # cadence i2c controller version 1.4
> +      - items:
> +          - const: axiado,ax3000-i2c
> +          - const: cdns,i2c-r1p14

Combine this with...

>        - items:
>            - const: axiado,ax3005-i2c

this. IOW, use an enum with both compatibles here.

>            - const: cdns,i2c-r1p14
> 
> -- 
> 2.34.1
> 
> 

