Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889416;
	b=1GyNauIS8hw/xQ7lk+3D9ur+BlBIlBK55gD6pzVV2A60I6XuyToqy61eHQ83GLaz3aP3
	 9UEG3kbR+sD8H/7cuan/+Hou4Toe2Wx9ViVCNdTiRrBaJQ6vl2Z6gaoG76txKQ+XI7xWH
	 7Q+zqIB/IgSGp4hdIdNRLIC6nJFrxlYuwy3LrKh55TYwtsczxiCtwSYuuC5lSkyR0UlZM
	 LPRaryvIySUxaU1PVu+Lj7FHfu/gRy79oDAs7KgHDJ+0IlbmfwPtOSpkwjUb7QZiQXWRz
	 FAIhPfzhH3o6FIyDUabUsB4EVqpN9SoeKS5O6pSffqfKCkSSMvzDFviUFULTb84FPjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
	b=N4f+bfziDECN1sVetfugv2dWR/BoFS1OcpC62UKRVRxQEkbj4BJx9dS/j5lh0ods4ptJ
	 K1kvp6CSZCi9PdYhaDz7yUYOZZ3O007flFP27wsA8KzkH70OxgmeF8FBYoFLJj9rHiqwp
	 pj+KB7C+PQFZqt5ukS0OGlthIiuvRRIRFEvCnLsdJ3xnLzuXAuI5s2QWtbjld51yvbMuZ
	 3Qwfi5OkSiByGkTraI1l3w3Eryk6+IMt8YZ/wBcwAsymrOji+kKdvW8FuDiQtacQEk8Cj
	 60UsAzEIczzjceSIHeEuzVlelvCqWNg8/faPeU2FirYa2sF/TsontynNLGM3KdV+/9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="dzd/kGXO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0079A606A31A
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 07:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0079A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=dzd/kGXO
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso411839a12.2
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 23:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889414; cv=none;
        d=google.com; s=arc-20260327;
        b=MFCoe+mZt1Y4qb+9/ZhiKDlN79Y3zoq0XQRXZ9XabRpf4vLJe3L82F3DpLUp/FmAcV
         GArW5cExG9DU4qb5nV9YKF4F9yH3357sDvri8tv/LhmoOIyVdA1ciBFo3TAluB3QBZHP
         DcRh7UrluEpNLEp6/iJPIP45mgQG0gF4EARoiyq9ZiHEtbeXZ/bPqXrTPfX9BPTBhyBH
         x0/VMywCQ5oH3GJbV+jd140fsER/z9fxncF7+/sHobeFHH3AvkFMxF4l6KeJ8xVSHb1U
         7whOnGKbQm0rO3GIJQ1GKpr6Sr26wN1doXReK3WLUYUA99coK8QKfEmiVazY2BiFHLlF
         okPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        fh=f6rH011LQzPgCWam7YvtkgGsm/MjcGQkfrwOjtjEgpw=;
        b=Im1F+JpUx5LjSloIpJp53FmI1UXgFm/Eaq2hbhlIXtf0A651r9uhEUI7FjXbTn1eHd
         4hthI49c9I4MbB5Rkh0g8RICodHw6pREsMhQkW3VuOYx4RpDcuv7rtfKTmG7pqJtlLmz
         vqlyRVzoMkOcgJiK+HgPDXT+5GiIuWYsYbd5J4F4ImGud+BM4+x4KPOcv3TANS2odPPX
         BHrigrw7ifcZFMX7M0OJtvLhAk0Jbnf0hShPK/G57nomyuwbTypm80sNY0EbzKGq3FUG
         D42BTjlIBrOHmqmoGa/vzUaOfUbp8zpmCPwfcoyDM9+VH3GGLThseFntcfgwxxVaoCRB
         0r2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889414; x=1797494214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=dzd/kGXO4G1rv9/VJT5OLbRnAhGt+sQOTwLzGIrc6cO+zgl9yoPufUzKJC56+4prTp
         CCi5ZhFFPiSV3ByOrLBvQUMIMHpRcjb/Eo3wU6ibzzr7Pbm1/LspyZLrI7VWpqBqG1KZ
         /oA8KDmxAAVsH0hLMx7CrsuDW70c3G1wFW3Yw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889414; x=1797494214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=LNnv+TYu0FSnxPijGNsgOcTDruT5f9K0iPc7mOidocQX2kP6qj3AnqV8tKZQmrEJ9t
         ByHrVOLB/fl+hFmeKWSMEEvEhNPGPrbOuC0Av8PtnYDYr7z69slYDQ2USM4ViuAlZkX8
         RBgU3ro+egA5qx5beWLgpYNqrv1F8sK/gnJpayP5MTE6Mp6bVeYQI17FDn0ewKbKyOGz
         7Z7nQU39N4IHdWaQ+8yYOj/HBwJnW2wbp9rVmt08DZ/xoCpx1LWC9Y6KDWL1BLcla3vV
         y8n1nc4YbY4tub28Qc31rC8kxNIrHuH1tyMY7xpf7STFSPjEIX5/FmL2ox4Ewzt0dCtl
         7J/g==
X-Forwarded-Encrypted: i=1; AL+hErFqlQXmStyY0z7lzNGueucJXKHyUaA6XthYULqtk+tQ0+TDs0YFzuvhRnWW4iqPQvpbfshidg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYWP20C6tumZ+GGsZg5i3Z8rYruXXueJ1Zew1/IH3B1Wke3nHI
	nq0x33W5wBTiwkvkb7jsNvTf9MPAxOILGMs9LXhGl3MLSJ4uguTXySeaa1LwUA3OySfxL+35IQF
	9HL9kIGAgCBlziXN0yLJkaC1Cv49vr5lY/w32+8IYGQ==
X-Gm-Gg: AZFdTZf5oAkPdLK5EdemKzfjknWtUqQl8VNJQ5iwsTrtnasc2Sad7Zvr3GXwmPYf/ie
	abWKrm0NbjT9/feZ8LA8tVvjQIo3+UUUMnKpMby/G+2dvtC0d0pz2ODlW7OcCOpK0JsbBEF7pRS
	+n/WFFNzihCWEv3DsPa0mjCK+P+qwBvnQGz/eM2qF2eIVs1iReTCx2qOPZGiGNH79m54Ilzac9U
	pOy4ymRO3J5/P+lVeHMximUnBQGExJRyfj+HQW4ENqHmCMAbmdhpiSNEFw6fDlFtIOMoUNVY8XP
	z0HVC1FI7+0GRRrc4AysyHFe/WAMcdy7C9++PUe2L4IGfDW4bwn1he+gJ8vgU5LRKrBYlr9k6sv
	lEuWpk+RG4T6fNfXAG+YLdChNB7wOPgGdzaqjKHQSuDokOSyW7JW4DRs7FiVDFz1ge1vEEymnlJ
	S+qfZOd6OGMbDqwH6bbcgpiA90Adv98AyL1VwfAJ9elWUNqYZdIf0CD4w=
X-Received: by 2002:a05:6402:1ec1:b0:6b8:ff75:9b45 with SMTP id
 4fb4d7f45d1cf-6be65f5fb70mr2823544a12.24.1796889414354; Wed, 09 Dec 2026
 23:56:54 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210075114.2258219-1-piyus@iiitd.ac.in>
In-Reply-To: <20261210075114.2258219-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Thu, 10 Dec 2026 13:26:42 +0530
X-Gm-Features: Aa3M54peSHmLkB8Cgk6u35nBq1UeWBpjoL6PWBtWLQfpbOxkJHrDM9zLwtyy_Tk
Message-ID: <CADq=QSzCTddCJF=X9oU-cHRWqOxF=ythOA8D++CZ38JBcCpqNA@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of
 the mac header
To: Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>, Christian Hopps <chopps@labn.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

There is already found a patch here:
https://lore.kernel.org/all/axkEtM72cUrTcx3k@gauss4/

Sorry for the noise. Withdrawing this patch.

Best,
Piyus

On Thu, Dec 10, 2026 at 1:21=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wro=
te:
>
> When __input_process_payload() puts an inner packet into a new skb, it
> copies the outer mac header in front of it:
>
>         skb_set_mac_header(skb, -first_skb->mac_len);
>         memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>
> The new skb comes from iptfs_alloc_skb() with only
> XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
> checks that the mac header fits, and it can be longer.  For example,
> when the ESP packet arrives through a pim6reg device, the mac header
> covers the outer IPv6 header, its extension headers and the PIM header.
>
> skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
> than the headroom, the offset wraps, and the memcpy() writes mac_len
> bytes about 64 KB past skb->head:
>
>   BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
>   Write of size 248 at addr ffff888048ff4f58 by task poc/9634
>    __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
>    iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
>    iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
>    xfrm_input (net/xfrm/xfrm_input.c:705)
>    xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
>    ip6_mc_input (net/ipv6/ip6_input.c:640)
>
> A user in a user namespace can trigger this.  We did it with a pim6reg
> device and a hop-by-hop header in the outer packet.  The bytes written
> come from that packet.  In one run they landed in a live struct file.
>
> Make room with skb_cow_head() before building the mac header.  If that
> fails, drop the inner packet and count an input buffer error.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egres=
s) handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
> GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
> KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
> Through pim6reg, as uid 65534 in a new user and network namespace,
> mac_len 96 and 248 gave reports before the fix and none after.  With
> mac_len 96 the inner packets are still delivered.  Ping through an
> IPTFS tunnel over veth behaves the same on both kernels.
> Reproducer available on request.
>
>  net/xfrm/xfrm_iptfs.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 76272b0a1829..deffdc00c1e4 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_st=
ate *x, u32 data,
>                         skb->protocol =3D protocol;
>                         if (old_mac) {
>                                 /* rebuild the mac header */
> +                               if (skb_cow_head(skb, first_skb->mac_len)=
) {
> +                                       XFRM_INC_STATS(net,
> +                                                      LINUX_MIB_XFRMINBU=
FFERERROR);
> +                                       kfree_skb(skb);
> +                                       data +=3D capturelen;
> +                                       continue;
> +                               }
>                                 skb_set_mac_header(skb, -first_skb->mac_l=
en);
>                                 memcpy(skb_mac_header(skb), old_mac, firs=
t_skb->mac_len);
>                                 eth_hdr(skb)->h_proto =3D skb->protocol;
> --
> 2.34.1
>
