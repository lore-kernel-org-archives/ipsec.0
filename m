Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057636;
	b=nv7Wp12vDTUtDYykI1IClCOz++MEknnvZIlgnrnUTblBwh5CLr8Ux6mxP+XZXpJPqeBy
	 vAeI1EeaU0js5bmNGvcpJunNogBVvVTbtBjTpje0SgfvzgudjznGbAdWnZWC8+WHY3R5G
	 5Ctv+SXc3UZUJkdvA5Rrg0kJMO1di9KiQY69UlIU25svadNlUB2uVnbGFQkHmd63H76nM
	 x1p6ZMyubWOKTR42VbWrIdLbTnWi6i/lHKP6L2ByOL0MbwpzxnhC8RYLAaQREgezEqFWq
	 ugskDPsMhOcVSTM2wlC3WBTH53hbTOIq2u/cRfRW6Lyi2v8Yj9VHDyB8uVsqUG50XqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057636;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=3LVHBP2SeiJgnmkMSrqPxsQDDL2oA+Iam1mZi8mSv0c=;
	b=0rCr2GfCpDuGbnTpDQmMxFA7qBtuWkpP0j5L9eyx3pdMdJ76hOeC7M30UOH+vqDwM8ha
	 RN+wzY2QPshAkASU+u8O4+Jnjnsd/4VogRkXMuMuitZo9CRLwdena783+a0hOVnvEx6Ci
	 A/8qix+DiCIS+7Y5BdEv/O7f/D4EODoyyW+4IvkHfjgAFtULywpJO2bwPYtjDYMI6lsUG
	 lupR4GXJHgTqQ5vV5NfjAkwGUOr8ns9k7KBDTPU8c+HfQ418mXUd+ToDxt8J5BWzydoqr
	 0aOgJ+L0fKExlIp4idE7hnv3twhYtRcBARr8QARSuSjXgd83g7iVlbi9QnOg5wPtQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=fmd5nqvn;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A2E606A327
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 16:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A2E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=fmd5nqvn
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jdVTk1f94zNlDX;
	Mon, 30 Nov 2026 17:53:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796057626;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LVHBP2SeiJgnmkMSrqPxsQDDL2oA+Iam1mZi8mSv0c=;
	b=fmd5nqvnlLhw04eW9b4tu0EUd2Sz5CjAu3/OG9i+VzqUvBI3n2OaJbynie4vLkv5wPaC0u
	wxdcdBZB15G+m4unpDkHwdZ8FFI4x62sf88GTulCDhirbgSAB0lBgYVkQUnqFT3RdN3uCu
	SIx5WDrLQeW8Y9tvJfaPkqnXFbriaTm8WxQHi19FzfXiswD9lI4g63tt4WXKpXjBe7orGS
	bAangz9LNgTXfUIXTR3VhSjgw3BMQMjn57gCKpnPrvBLvhRce4FIjuiZ2qNhRVHaOZuYuT
	4LFYYUoBAL/MTEGYLNSbqwsw4BNhm+0nUpipMU5CSfHmX0+tDdlPMeie5d4+uQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: nicolas.dichtel@6wind.com
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec v2 2/2] selftests: net: add a test for xfrm policy removal
Date: Mon, 30 Nov 2026 17:53:35 +0100
Message-ID: <20261130165336.530556-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cf320eca-ea8c-4672-9b45-d812fcaf242f@6wind.com>
References: <cover.1795797791.git.ralf@mandelbit.com> <467acfb25f93252b01f9f096037ae248b8826a56.1795797791.git.ralf@mandelbit.com> <cf320eca-ea8c-4672-9b45-d812fcaf242f@6wind.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jdVTk1f94zNlDX

On Mon, 30 Nov 2026 11:14:53 +0100, Nicolas Dichtel <nicolas.dichtel@6wind.com> wrote:
> Le 27/11/2026 à 17:48, Ralf Lici a écrit :> Check that a connected UDP socket
> > +	ip -n "$NS" addr add "$SRC/$plen" dev dummy0 nodad
> Putting nodad for IPv6 only would avoid a warning on IPv4.
>
> > +
> > +	# The SA that the ESP policy requires. Its packet counter tells
> > +	# which datagrams were encrypted.
> > +	ip -n "$NS" xfrm state add src "$SRC" dst "$DST" proto esp spi 0x1000 \
> > +		reqid 1 mode transport aead 'rfc4106(gcm(aes))' "$KEY" 128 ||
> > +		return "$ksft_skip"
> > +	if [ "$mode" = flush ]; then
> > +		# A flush also removes the ESP policy, so rely on the output
> > +		# default instead.
> > +		ip -n "$NS" xfrm policy setdefault in accept fwd accept \
> > +			out block || return "$ksft_skip"
> > +	else
> > +		ip -n "$NS" xfrm policy add src "$SRC" dst "$DST" dir out \
> > +			priority 100 tmpl src "$SRC" dst "$DST" proto esp \
> > +			reqid 1 mode transport
> > +	fi
> > +	# The allow policy, which takes precedence for the test port.
> > +	if [ "$mode" = expire ]; then
> > +		limit=(limit time-hard 1)
> I wonder whether a 1-second delay could make the test flappy on a slow system.
> Maybe time-hard 3 with slowwait 10 would be more robust.
>
> Regards,
> Nicolas
>

Thanks, I'll pass nodad for IPv6 only and use time-hard 3 with slowwait
10 in v3, as you suggested.

-- 
Ralf Lici
Mandelbit Srl
