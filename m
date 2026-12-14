Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C9B606A32D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp6Qf14fSz30DH;
	Tue, 15 Dec 2026 04:20:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797268857;
	cv=none; b=CLzKF6QTNL9sr+bOxd1+pv/ph9WB5Ly/POZecg6Myx6nADMwGhqsJdzKU07dXwu6g8fknChKqg+PdPQ4bLDX+DQUT7jzmNXGXbTYGClnfHHBQCaHMNBvhRHYevfncfgf7coASa8tDoq7qrE0Q4Wmotnot5Gzvexuq1O7ySJedArWYPKxXe/fhVi73akNKN0PIhjAQ5GsOCun3hhyswx+Eq5dVNQN/h4Jc4NkPjwknYyQS/GZpvRwPql+A0np+oCGMKB5vgdTGjdAo5smHYklP1T7IGBpZ6dEohR9wCJUoaCpdWNbyCI+rkAvjXesSkhnUYpG4DXh4uqfHL0oteyDFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797268857; c=relaxed/relaxed;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=mAyMExDyl7ouWJ0t2KbmQslwAkLpoOu4s7H51EW6aCeISZ5SHURYYFc9z+GI8t8dBr5uu9Y9g05c50XPHi65vt1OQRt963SC7JV2Tut9G1WtEZ6z9OhOQQIaL8jDzY701aL6+oTrzZ/ZKct7fHqti2dojZkiaqRKl6pzgqvAb+890hXv3RbJ/CNKaesaD48EAN3xKR9RL3ofAD/ppKXkpUJPJJIqHHEbCDaAFmw/7pGIy5AK77SYpBWL7STf+r8qV7onEJd4SN9rIvsZniBLlP0Shko8ouZ1SsUoCbkB9xE4F8Xjb/y+bsAlyADKZJP4L+Obx+opq37ddlJmiyiKzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=andi.shyti@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=andi.shyti@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp6Qd0L89z2yDc
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 04:20:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60BB8410C8;
	Mon, 14 Dec 2026 17:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7918F1F00936;
	Mon, 14 Dec 2026 17:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268854;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A7m2UWLAHI7JKKd19ggobSwVuW06dVTwdY/0GPRUTg1P6DXsDwHiKTgRZkcgYiBID
	 QNYssLiq2pDYevLNzilL4NIXuzk22Nb8D7ZgrLf0G3/AQj5iqE/1LOrXDZ0iLgR2nC
	 MtLX1JJrjz8f1hghkWMp6TmWeDmqd/NOVk4qPV/HPhfO75Ks5TDc84M/9B/pbOVvLx
	 fTHZuB0tYEdoBdc9n4Qzy9S1R8e+6juMUQLSVv6YQKerYBNgnOtvCLzn1m3N4R8JWY
	 DxNQQtzTVOfHRMHXET+FoFARONeXEPFnpSKZWNe+OhcuD4ud1fNEpn60ScZy2pRb7F
	 teXZtyRcJZppQ==
Date: Mon, 14 Dec 2026 18:20:47 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Wolfram Sang <wsa@kernel.org>, 
	Chirag Parekh <chirag.parekh@xilinx.com>, Radu Pirea <radu_nicolae.pirea@upb.ro>, 
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH] i2c: cadence: Preserve control register settings when
 clearing slave FIFO
Message-ID: <ayAlIyDlsVhU7Pit@zenone.zhora.eu>
References: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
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
In-Reply-To: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Swark,

On Mon, Dec 07, 2026 at 06:10:31PM -0800, Swark Yang wrote:
> When the slave interrupt handler sees a NACK or a FIFO overflow or
> underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
> control register. That write replaces the whole register, so it also
> clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
> when it enabled slave mode. The controller then keeps operating as a
> slave with both clock divisors at zero until the next mode switch.
> 
> CLR_FIFO clears itself one clock after it is set, so a read-modify-write
> of the control register is enough to flush the FIFO and the transfer
> size register while keeping the divisor settings.
> 
> Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
> Signed-off-by: Swark Yang <syang@axiado.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

