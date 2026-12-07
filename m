Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606948;
	b=FvR+qdXMraPAkgK+itNpSiArCGXXMYU3K7R9+BHSbEPH7r+ZGuLEI1PS1fTUANVqDPCh
	 WvfBmLqYyfIKpMArvQYzoTmMvhJ0tf6NlYNtJ8nS7UMb22WTYQ5/Mkyvd+dNy6EtL2MFe
	 nihkMueVeqPgLD193ZCzVQRVzPjqX7XXj2S1j51MrEje9w6Z/ik+lBlzbdo9LQ44cB7dO
	 +2T8TQiO+YmuESN+VtZjLUKTjTcVczK+wKyNV6r+NGvStEb/FJw5+5arIurhan/eO399h
	 gQsnB49CA3FOAUvIv7yE2Xo79zYomq3+duUhuxHRgET892lJHlENlmswAGcoxIRiy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606948;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Citrus-Version:X-Citrus-ID:
	 X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:X-Citrus-Spam-Report:
	 X-Citrus-Spam:X-Citrus-Trust;
	bh=e3HTmydReYqQi33/ZuEmiZRj0s/xNC5dTThPgQYRl44=;
	b=R6DRKSNui14JcLk2ygt8sZ79Uhgt8IjonEjTo+DmfTubmIMiSeXCQXQzj8nPRJzsWi6J
	 GAZoBweUmS18/v83KQjfHI9dHBP4oriaKTt8ZZuSnjod8EqqTLue2/iH0ZrjRW4wZvbYa
	 bd6hSt3nj1IctEnod0lYb3V14dvUK2aP0Yg0oNGltk9G4hBCy8mIkx60cKDgABTZpSAYy
	 vH7s6VFGUkEkgYu3/KuSHJeaL1z4uYw1qiqtX2AdwvkDHzbZ++sRMK/O3VCiKZGiTaecZ
	 SJxhgQ6YeFK7sChcSBg0qPPz/YPrmC0znz8sc/uky/tesCR7LAekPWOjEiVXXuODxTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=Mu1LkYrM;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AFD606A31F
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 01:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=Mu1LkYrM
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796606926;
	bh=CfaXyUBuwHlpd0X6o14cW6yFiyi+Eq3HMPf8EDyzqeM=;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Transfer-Encoding:Content-Type;
	b=Mu1LkYrMFnOzsVNvmwYT7ebL3fYNS9eIcUmNENKhZed/3nExKjrZtV3fi3lSNo7Wj
	 G1Ski3armcYP0o+eQPav/UmjtzwpCUdpIkCyWRVhO9NN8o/GJEd/a68Kkel1boRdP/
	 caEtMvXzsWoPgs3ZawIRL9/LqwEW4nwtMs9EwMvg=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6B71SifS028315
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 7 Dec 2026 01:28:45 GMT
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 01:28:44 +0000
From: da@citrus-it.co.uk
To: Jasper Hugo <jasper@jasperhugo.com>
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev,
        Steffen Klassert
 <steffen.klassert@secunet.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        Christian Hopps <chopps@labn.net>
Subject: Re: [BUG] xfrm: iptfs: reassembled inner packets end with the outer
 frame's Ethernet header (virtio-net, 7.0 to 7.4-rc5)
In-Reply-To: <20261206170559.53728-1-jasper@jasperhugo.com>
References: <7d11f88c-64d5-8790-8911-0f8544503e71@citrus-it.co.uk>
 <57705a2a-86ba-34b2-e4fe-925dd1a87e1d@citrus-it.co.uk>
 <20261206170559.53728-1-jasper@jasperhugo.com>
Message-ID: <f2c8959f17a7ec922412ae3bc207a3e5@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106B71SifS028315
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.0
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP 0.331
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

Hi Jasper,

Thank you. We reached the same cause independently today: 
iptfs_reassem_cont() completes the split packet by sharing the received 
buffer (iptfs_skb_add_frags()), the packet waits on the sublist, and the

next inner packet's in-place reuse then calls skb_mac_header_rebuild(), 
which writes the received Ethernet header over the completed packet's
last 
14 bytes.

I have tested your patch as posted, on Ubuntu 7.0.0-44-generic (the
same code as mainline here), on the router that showed the corruption:

  [0 bad packets in 400,000 forwarded; next hop
  UdpInCsumErrors +0; single TCP stream 720 Mbit/s]

Before any fix, the same test gave 42 to 46 bad packets per capture of 
235,000 to 318,000. Every one was a full-size, split inner packet whose 
last 14 bytes were the receiving NIC's frame header; comparing each with

the sender's retransmission of the same TCP segment, exactly those 14 
bytes differ. The next hop's UdpInCsumErrors rose by 14 and
36 in two 20-second tests, and not at all while idle.

Tested-by: Duncan Austin <da@citrus-it.co.uk>

For the formal submission, I think it wants:

  Fixes: 5f2b6a909574 ("xfrm: iptfs: add skb-fragment sharing code")

That commit added the shared continuation in iptfs_reassem_cont(); the 
in-place reuse from 3f3339885fb3 was safe until then. Plus your 
Signed-off-by, sent as "[PATCH ipsec]" to Steffen and Herbert with
Christian, netdev and ipsec@ on copy, so patchwork picks it up.

We also tested a narrower condition: iptfs_reassem_cont() reports
whether 
it actually shared the buffer, and only then is the reuse skipped. Same 
result (0 bad in 400,000). Both are correct, because sharing only
happens 
on a non-zero blkoff. Yours also skips the reuse when the continuation
was 
copied, which costs an extra skb in a case that was safe, but the reuse 
path qualifies rarely, so I doubt it matters. I'm happy with yours as it

is, and can post the narrower one if a maintainer prefers it.

Some of what I wrote earlier in this thread was wrong:

1. XfrmInIptfsError rising by thousands per second is not this bug.
   On a 1500-byte path every inner packet over about 1,440 bytes is
split,
   so each outer packet lost on the way abandons a reassembly. Our 650
to
   760 Mbit/s tests were overrunning a shared office line;
   at 380 Mbit/s the same test gives about 12 per 20 seconds.

2. "ESP leaves in sequence order" was not true under load. The default
   fq_codel on the sender's single TX queue reordered one SA's outer
   packets in TCP bursts: 311 in a 20-second test, up to 39 places,
   identical at sender egress and receiver ingress; with pfifo, 0. We
have
   not looked at why one SA's packets land in several fq_codel flows.
The
   packets the reorder window then drops as too old are
   freed without any MIB counter, which made this hard to see.

3. This fix does not explain the page_pool warning and "Bad page
   state" on 7.3.6, or the damaged tails made of zeros on another
   receiver. We have not seen either since; if they return I will report
   them separately.

4. With the fix and pfifo, the path from my second message (650/8
   Mbit/s down/up with inner MTU 1500) now gives 618/582.

Separately, and I will report it in its own thread: on non-ESN SAs on
7.0 
and 7.4-rc5, the upper 32 bits of the sequence number that IP-TFS's 
reorder window uses are not zero (0x90 here), and on 7.0 they sometimes 
change for a single packet.

We worked on this with an AI assistant (Claude, by Anthropic), from our 
captures, counters and the source; the testing is ours.

All the best,

Duncan Austin

da@citrus-it.co.uk
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

