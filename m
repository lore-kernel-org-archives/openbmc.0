Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5219606A31A
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 02:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=iCjjs52R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlGJ63F6mz30NF;
	Thu, 10 Dec 2026 13:05:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796868326;
	cv=none; b=E9hBKataJQSNI2rcNe6RuiNcMU9Jh5Y88l9vUqN200j85jZD2MkDY59hO9gYnDOre1eRQ3NIB/YWA54dt5pV5cfg1LfiJa6fM67hUfpsnEJKDg9qK7QUrtJLm0k/3UBXWJF+I47gY6Ft0eWhcQhyT/4YKn+iz79pY+wDxgaDM07WIxVubtpuXYvzjWpBmmxLD16KJXUrAbK1WhGgJzVb+eT3dkRUWLPNGf7dVue7RF9cSK/ztZR2+qrm04WSQbqqM7sBtvAfhXWR6dVj/50DDh2nbJ9ILNDkPq0fIvtfjke30QtmpfgIcoECATXcJ2mrM/HKP+WB8y3iW+7Ee03z4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796868326; c=relaxed/relaxed;
	bh=UITe27bVO2g6iRGbxMg+BHaQSx3lhgagQvxiU7YVWCg=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=BqYSD80zMuIIlEWPyfA4wxAMWCH/NAj9N2PZOjyORPIhY6fR5W5/aHoHugJVHjFX7VfgbJa5JyS/S8M6gxhIIKkGIZWkNTGcLNDaUutqpzdzbugScxq+d2XqGQ9cu/WAmO9NYtSE1R6Jcr28jvO5hfMPG5XdqB1/jTYOdHpp+4jx5LRxLf7cW/e6MDydUp+1KQ9Fm8zL6ahFpxSsU7VYuISqSE/pivVERZbQ8zc1uWV7qrJKvaSY+IsMGMjFzlLTZVwJCw/mTWLqndqa05OY6uKhWJq6B8FLoW4/EMG91OMo4SwKDyzEboGX6QmSieMyOyjzZJnSiKrVWP16yDsJ8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=iCjjs52R; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=iCjjs52R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlGJ55DXzz2xqv
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 13:05:25 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796868325;
	bh=UITe27bVO2g6iRGbxMg+BHaQSx3lhgagQvxiU7YVWCg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iCjjs52RoBaFHmavvC23kVUI9RUMLU4WrJ/5LARi0ZVKt1Dq3X7PvSjVWnd15IcTs
	 quhdyiKTji9Kg4FOpLYaN4+8IHv078EVyN+mRian1W5HqcUojaiEqHMQR91tMRdd4z
	 aDj2eUD48p26yOxdGfbA84Cz+n1LiiWUfYPqQb94WS4s05Csk+yMpSKXmr8zLWUL4o
	 ShjtIKKiHxFItDkZZQ4RdrjBizlWRmevePSnUisR2NVH7Wf+stQI642hErSIv3nRzK
	 xa8VADecKJwML/S2puI8hRJK1bzmxP4+ZHAy+p1rY9XrDzlJWDSjf52FoBkWZmspW3
	 jLu2+rLBLc0bA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D70A16017F;
	Thu, 10 Dec 2026 10:05:24 +0800 (AWST)
Message-ID: <d0e64e980eb129dc08b341426d685751a5574c26.camel@codeconstruct.com.au>
Subject: Re: [PATCH linux dev-6.18] i2c: mux: Release mux_lock when parent
 lock_select fails
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kenny Hsieh <kenny_hsieh@jabil.com>, openbmc@lists.ozlabs.org
Cc: eajames@linux.ibm.com, joel@jms.id.au
Date: Thu, 10 Dec 2026 12:35:24 +1030
In-Reply-To: <20261209053800.2476129-1-kenny_hsieh@jabil.com>
References: <20261209053800.2476129-1-kenny_hsieh@jabil.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 13:38 +0800, Kenny Hsieh wrote:
> i2c_mux_lock_select() takes parent->mux_lock and then calls the
> parent's lock_select(). If that call fails, the function returns the
> error with parent->mux_lock still held, and no caller releases it,
> since the caller only calls unlock_deselect() on success.
>=20
> Every later transfer through this mux then blocks on parent->mux_lock
> forever, and a later transfer from the same task deadlocks on itself.
>=20
> Release parent->mux_lock before returning the error, as the error path
> for muxc->select() below already does.
>=20
> Fixes: 75a2309ac814 ("i2c: core: Add mux root adapter operations")
> Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>

I can't see that you've sent this to the upstream i2c list. Please do
so, as I only take fixes into openbmc/linux that have first been
applied upstream.

Thanks,

Andrew

