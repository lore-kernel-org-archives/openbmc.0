Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F447607766A
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzHYSSLI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTp5KZKz3c4l;
	Mon, 14 Dec 2026 20:07:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239278;
	cv=none; b=gQXeP6xHdAGCB/NvjQfhf4T1l0imZ72pY8aRWyIx1FD2g+heLNshJYuRNx8b912nMRgUmdRgel6mFiN+5sVuDY+QVGnO+ylyijjeHiWRu1u+sW/ZnfCflxEXSqcFvaO13Xc1qj1xhNQBzgNYXxWJkFF8fAIlJb27wdt12LmfPdIyewzFYprz2k3RB2WSZNXyAssLU0K8Bv18BCPI/eyB+X1qESh3cpzn35y4dtNpMQ6EN2+bk3pJXUfdrT3cQcbLLi5ER8JrvOFzaHjp45//Hlu3wHU8Bcg3MLu7yTvVFEoPUs/+7JRSC0QjI3H7oc/VM0Emhqd3n0fWY04QFGJnxg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239278; c=relaxed/relaxed;
	bh=6JFXy20G+g9eP/zOP107OX6kZAgnVQrpkVDVuTE7Yy0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=E/kPjg6zWSnAKs3Jql1xxWuNJ0mwI7EOyl0fLRBuRN7KJTi+r9ffUa3VFzuQD2p7na8VsaBfX+YrmnaAzT/hZVIg6lZs7ZhZkA+eY94RqNhNnH98rPWoVC2rxjDvva+3TE358S5B12++nnCs4C0eeqpSkmku0M59voDxg+/yUbqx6PBzjcMqMSyEt/2wQ8MLWxbF6GGl8QLrCawffpIbUooGeToEHXXT3rJpXzz2IGr6K3NFuzolKL20RMadtDPNpLGzrz4aNyak1SIAt1BPXa919+E3d/VzcYTd4qmZLCKsfA22ycQ5p50n1h7iYQbLYjTHifUqw0j9tRsY6C3o+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzHYSSLI; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzHYSSLI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTn6SbCz2y7p
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 20:07:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B1F5418F2;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFB91F01801;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=6JFXy20G+g9eP/zOP107OX6kZAgnVQrpkVDVuTE7Yy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NzHYSSLI1mRvXfkMaiubgyVl+Pwlm0M4ZsAW7zoatfdc6Ql5sJt6IO59t31H6Y1yM
	 6tqTc6R+IHnevANpPx7mhUgzO4Z9YUK/3U3UXyWvWupkOGtBzRbO+w9vC6SQYXqHj1
	 R45cXy0otgtZ4gEXMmb9eQ6kD/k0L9xhH0CTyPXxeAQ38jWcdfb4zt4Lb9MD66q8wS
	 Ns8GWEXByJDiZU6Glw2/CNdN+ji9zXjCzdNwMOc5345XFewpJes8gu5F7/PYsVEUP9
	 Hv58YJvDWDJEYwxVml2brFO2KbREbHdnmexDCWT16hIvRI0oAHNBbmWFeAtC8BqSH8
	 H5HHNWc4B8l1w==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andy Shevchenko <andy@kernel.org>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	linux-kernel@vger.kernel.org, Tomer Maimon <tmaimon77@gmail.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org, stable@vger.kernel.org, 
	Benjamin Fair <benjaminfair@google.com>, Jonathan Cameron <jic23@kernel.org>, 
	Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH v2] iio: adc: npcm: initialize wait queue before
 requesting the IRQ
Message-ID: <20261214-gay-meticulous-stork-214753@quoll>
References: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 16:21:32 +0800, Yuanfu Xie wrote:
> The wait queue is initialized after the IRQ is requested, so the handler
> can wait on it before it exists.  Move init_waitqueue_head() next to
> mutex_init() at the top of probe.
> 
> Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the wait queue together with the mutex before requesting the IRQ.
> ---
>  drivers/iio/adc/npcm_adc.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





