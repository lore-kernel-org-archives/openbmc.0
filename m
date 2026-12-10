Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3D9606A31A
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 02:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Xqi82G+1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlHHf4VHcz30TY;
	Thu, 10 Dec 2026 13:50:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796871006;
	cv=none; b=jBT/USCWHCZLf8oEwOfx1jgs5n2XmOjegcPavg0906b5/rVR0vYSri6Dyb0dDqPzCQZQebZiSy6r+RR33/OL5BS5CkOZEsjaE/RcF4Yzt5w7cIcFU5PTpEhT+53wDi9gwBuAPLRfekbEwmBk4CnjlHGYzackg+YK3FN713u1UI+0tywGAlprOWoND5LMy4cEA5ev6q45ieB6QOtvSGIr91ImffJ57+P1NeHt81279HHTFaFhEFRFQsf+MmsY6haAYPDGWNiW40KYYg8nlXigihyUGVTppVZOuhXp2VoCYnCvfpZJr9i8fHdyVWa+6ynTE6MJp+GVpiIIC3ZfM4cKMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796871006; c=relaxed/relaxed;
	bh=fZeEabhgFCCpd2qRV2lKENZ1lr7fhp5+AgXo61b276w=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=laIrntkkp2To05Ae3p1qGJdmnlSIPvLiRbTr1yuO91Or6BVbbigqSrHenMYnnCM+3H/stYE6ar8U3akOiej0d1IMKu9RBxgesgPR+1QYDvhnzgUmgCR/N0n/WN280YUm64xTpnqAeU38E+Cd+bH2YZlw7kMwT0RgeFTdV/3hRTNVOS1eut69qGdTwHD3iV4OJO1tog/gTnWWNfxNGkSiF7WS7smH+/Qky8/1/JWOJl6aQGy3P1H1dBklo/mEyKxY2G8UWxn4XbkGy0dctS6a8WAzW1atMcCkIjbMIiNKPMORCsoYxejNBVbMhSH4pmPF7lsAChzo/z1gTFzV2FBuag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Xqi82G+1; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Xqi82G+1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlHHd6CMLz30Lw
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 13:50:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796871003;
	bh=fZeEabhgFCCpd2qRV2lKENZ1lr7fhp5+AgXo61b276w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xqi82G+1wpYdgh7B9XUv5L3w6PdaY9tXqvQqz3Pt6WK/AuqKxdRUBZe7nM9NQ/DNT
	 mmD7srd2hzgo2Ce7zgsVxqDY/et1b0j8vMRvVrzkSp+yQR2pENkrrPObHzrGVHJAKl
	 7unLF3besx5Q2qMhF7T0kbIQQtjiropC/x2U0pg1ZyyB0+/eD430g3mny5K9CUYEUl
	 EFMwMGm7eqANzWuIJz1dz9hwNUA1sAvlVsGWAQ78pvM3K01YsCbXizY+toV35IXhXk
	 ynGt1+2OkWEDeKDRtBXXFcRjOrSNTWuHxYgIj7MDChQxcUQUhDHK9hYCZN2RMnwNTd
	 Y+LnbAk9XHZng==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id BE5EF6029E;
	Thu, 10 Dec 2026 10:50:02 +0800 (AWST)
Message-ID: <c5f25246b06d9e41c0d0ce41e689a0253a4b64fa.camel@codeconstruct.com.au>
Subject: Re: [PATCH linux dev-6.18] i2c: mux: Release mux_lock when parent
 lock_select fails
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kenny Hsieh <kenny_hsieh@jabil.com>, "openbmc@lists.ozlabs.org"
	 <openbmc@lists.ozlabs.org>
Cc: "eajames@linux.ibm.com" <eajames@linux.ibm.com>, "joel@jms.id.au"
	 <joel@jms.id.au>
Date: Thu, 10 Dec 2026 13:20:02 +1030
In-Reply-To: <DM8PR02MB8087F9B6914382C8CA350C838E542@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261209053800.2476129-1-kenny_hsieh@jabil.com>
	 <d0e64e980eb129dc08b341426d685751a5574c26.camel@codeconstruct.com.au>
	 <DM8PR02MB8087F9B6914382C8CA350C838E542@DM8PR02MB8087.namprd02.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-10 at 02:46 +0000, Kenny Hsieh wrote:
> On Thu, 10 Dec 2026, Andrew Jeffery wrote:
> > I can't see that you've sent this to the upstream i2c list. Please do
> > so, as I only take fixes into openbmc/linux that have first been
> > applied upstream.
>=20
> Thanks for the review. This fix can't go upstream first.
> i2c_mux_lock_select() only exists in openbmc/linux. It comes from
> 75a2309ac814 ("i2c: core: Add mux root adapter operations"), which was
> posted upstream but never merged, so neither mainline nor linux-next
> has it.
>=20
> The original posting is:
> https://lore.kernel.org/r/20220906202829.1921114-2-eajames@linux.ibm.com
> and the 2025 resend:
> https://patch.msgid.link/20250903155810.2839634-6-ninad@linux.ibm.com
>=20
> Since the bug only exists in the OpenBMC-carried patch, could you take
> this fix into dev-6.18 directly? Alternatively, it could be squashed
> into 75a2309ac814 the next time that patch is carried forward or
> resubmitted upstream.

Can you please add some discussion of the history to the commit message
and patch notes (as appropriate)?

Thanks,

Andrew

