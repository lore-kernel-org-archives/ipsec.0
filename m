Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995089;
	b=UfyGZt6KhHM1LW1I8JAoiGmlQ0KKG5vbPjd2aSw34rpjAt/LmxhSmPKpu/Ixu7Y4WGLM
	 i6D0XsidH6UlOe3C5BQpIVtjirxaa3jm5Qv4+v+KIlyTcfchtpgS/YIK4FmHpAehTAbrY
	 ecKpCRYTFD3zJH1Cpt6wudaAdR6mb6Lm2E+mFETcAxS/aX9fCapMp5gV43iUhXCQFIUxy
	 gt4EjCQRUfRdnYGeovvJTnDjKiiPcoEm64/z/tE4k9Ii9tSKMp1AyI+347oVqytbw26Sk
	 dWRuSoXitEBIDbWllOH1G9JvFYoNxILpDw/hPHQtCbrg2rx/Yh9aNfrKFcW7Va0TwXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995089;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Citrus-Version:
	 X-Citrus-ID:X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:
	 X-Citrus-Spam-Report:X-Citrus-Spam:X-Citrus-Trust;
	bh=4W++vqudim9+9CDETHBXc5vq68aHuh6SHrBov1kGcvk=;
	b=bXR4BFCvA1Q5vDLD0WZVG7GaaGhj0QxNIcchnLhMj2c9LpBIVXKduEd9BJbS/dS9W/Xj
	 6omaWgKD5syfGmFG4cj4cZcP2ZyoT0BaL3Zt1bGSwlla3usDUQ6gQT4bmKLr9+XQyQB3y
	 uWmBJAcJhsCjRhbRtudDzb3PfdCyYcn3+KDr8RPwsM0k3ya6QzHEVAQA09g57M11bJ3DG
	 N6jdQV/oEBinwCO0ylqEgldQ8H1PgIpU9BBVNQ2WwK7obuNSQv70lCOUf8SXeuaFVrIPm
	 MPtl7og5PVeAPfeDZQR9AmvYU5MPEWqkcpznCdM2B8SubttWNfKeKDJjyIkuUvvYCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=nGT3vB82;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FD3606A680
	for <ipsec@lists.linux.dev>; Fri, 11 Dec 2026 13:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FD3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=nGT3vB82
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796995067;
	bh=rHZ/20/b0q7iXjuURIjGwfTtL/0UJ8KSYgqka7pE+7U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=nGT3vB82IJYyflR2C7WvWhVlXaeaOrMkTXHf8z9M5xwK2rnII/jYP5YEXMSOoNKLM
	 PKBDr6FdmNKPJz2YCEvDK4kszo5cxMhqqDhB7Hck4HB17BZasBjZVab6bjGcgtFDBB
	 9xt/qf3XcpYMfDPtQMozP8q8gxdwKezBRxN94Geo=
Received: from ibm2-cl8012-fil-03.pve.eticore.cloud (99.b5.089f.ip4.static.sl-reverse.com [159.8.181.153])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6BBDHfTq002339
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:17:47 GMT
From: Duncan Austin <da@citrus-it.co.uk>
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
        ipsec@lists.linux.dev
Subject: [PATCH ipsec v2] xfrm: iptfs: restart the seq read at 0 in __input_process_payload()
Date: Fri, 11 Dec 2026 13:17:37 +0000
Message-ID: <20261211131737.729870-1-da@citrus-it.co.uk>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106BBDHfTq002339
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.9
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.571
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

When __input_process_payload() finds that the seq read has stepped
past the start of its data (skbseq->stepped_offset), it restarts it
with skb_prepare_seq_read(save, data, tail, skbseq). skb_seq_read()
adds that start offset to every offset it is given, but the code that
follows keeps passing absolute offsets (data). The next reads therefore
go to about twice the intended offset. Past the end of the packet,
iptfs_pskb_extract_seq() or iptfs_pskb_add_frags() fails
(XfrmInError), the next header read fails (XfrmInBufferError), and the
rest of the outer packet is dropped; still inside it, the wrong bytes
would be copied into the inner packet.

The restart only happens when the outer packet is non-linear and an
inner packet starts beyond the fragment the read began in. Seen on
virtio-net receivers with a 9000-byte outer MTU: 7,754-byte outer
packets in two page fragments, the first 2,654 to 6,110 bytes long,
mostly at the start of a flow.

Restart the read at 0 instead, so that the absolute offsets stay
correct.

Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
mainline, with per-site counters added: in four iperf3 runs through
the tunnel, before the fix 249 restarts, each followed by a failed
copy (XfrmInError +249), and 159 failed header reads (XfrmInBufferError
+159); with it, 703 restarts and no errors, and throughput went from
3.7-3.8 to 5.2-5.6 Gbit/s. The mainline version builds without
warnings (W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our per-site counters, kernel log
and the source; the testing is ours.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
v2: no code changes. Resent with git send-email: v1 was line-wrapped by
my mail client and did not apply. Rebased onto ipsec master.
v1: https://lore.kernel.org/all/91795a30b0868add99b805c1d6004efe@citrus-it.co.uk/

 net/xfrm/xfrm_iptfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013eb..1e286403929 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1063,12 +1063,14 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 
 		if (unlikely(skbseq->stepped_offset)) {
 			/* We need to reset our seq read, it can't backup at
-			 * this point.
+			 * this point. Restart it at 0: the reads below pass
+			 * absolute offsets, and skb_seq_read() would add the
+			 * start offset to them.
 			 */
 			struct sk_buff *save = skbseq->root_skb;
 
 			skb_abort_seq_read(skbseq);
-			skb_prepare_seq_read(save, data, tail, skbseq);
+			skb_prepare_seq_read(save, 0, tail, skbseq);
 		}
 
 		if (first_skb) {

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.43.0

