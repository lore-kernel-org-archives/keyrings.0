Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693448;
	b=bCohGzVVBe0Lkj/YV7rq2wtjQsTsWeEj09KvXJcNr4xTrP02S+9ENCOs5SUxBopv4mGK
	 ZCeYH5nOdnrLOhlu5v0ED8MBsMG+MG4Bv6T9bVz+Q2yCf0k9MkO+UXycMKbXnPGjMmGAe
	 AXbT4bUtfZ/JWR3NrFaDBCWFcvIcqOeHk7T267VQ6BixKdjXQfIkpMLud2x1oWKc9kc8+
	 12QyN2PovBTYHDaXhmcvw1wIyeUcYZzqEgId6wLrTpv5vLVLHRU2ZuhVPj7kMrxwHUEhA
	 RA95McCkzuhCMKpkxnSaY/wUXeH2qoXJVQkX4S9h5TUEg3pEh+Qgmumo7FRONVlLcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/wWvrowLil+HrkWjURCGtlhmMtXJ3c0hMB42W0rSuWk=;
	b=yQZxIigLhXu6UA9bBWEIuK9rpl/goVS8XRj/lx/pCViR8geaPQdi519kfn6HTSfBU3Ez
	 GCo5F/fUzjOF1RjpcFcFm47adA9C34tWyXvr0igxUy1LAwWGqwONuRa0uhBGfApqr6k6j
	 Q+qWsh7NrCeDzRrVW5k4zZJJocnyY95vYpRix3arXgV6DRszxV6fvRZ3E6b+z+XMO4dDd
	 wMg5B9jefw8v/MWqXqF+5I8Esp0Ie8T15zDyulQvKL67kjqYfYxJPm4Uw4Pav3LwkaLHu
	 UhNmuQU15LlnaCPN9sTrY+H0jcV0o6poasR4qTFbRPgcdt6JKyaopnDqvMTgH4QQJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzSBfn7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A9D606A32F;
	Sat, 19 Dec 2026 15:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzSBfn7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47981F000DE;
	Sat, 19 Dec 2026 15:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693448;
	bh=/wWvrowLil+HrkWjURCGtlhmMtXJ3c0hMB42W0rSuWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzSBfn7jukXl+l/FhjIOqrtRwEOj+4z4ifhjFbR2xt43w7oG+93oX7b9nHcT8QjiI
	 3/dKPq5VVNqyJ0HLHTsKtTpF/4ovxXz+sa538skTMPcAznb6YrtW8AUcSOLJgAZJja
	 G6oUPs9vPkCrYEsRa312StjujllW/y3fgpiq0W/VbV8YDxY3v9076+2ujHtxHMqApV
	 D9Y8U3j2SQyl17VdOET9CtHcgVfQOeh6XvYn0l9ck40GVawnLbR0X2v4Sa/1KllVLz
	 c8ckBMAMqLeuIo/VMcF5nyunwbrxMVBihZciEHNesap2WuUdBsPo6828UsKrMXNwls
	 Skv/E/epgCgCw==
Message-ID: <sashiko-outbox-279590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 15/15] selftests: test the seals of sockets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-15-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-15-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:26 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Low] selftests/ofd_seals: compat_entry() skips on int80_works() error
  return
- [Low] selftests/ofd_seals: missing stddef.h include for offsetof() in
  addr.c
- [Low] selftests/ofd_seals: ring_init() callers use errno and bypass
  ring_exit()
- [Low] selftests/ofd_seals: failed EXPECT_EQ send/recv can hang or
  close invalid fd
- [Low] selftests/ofd_seals: SO_DEVMEM_DONTNEED fallback 80 is wrong on
  parisc/sparc
- [Low] selftests/ofd_seals: owner_stays() probes CAP_CHOWN with
  hardcoded uid/gid 1
- [Low] selftests/ofd_seals: ring_run_sqe() conflates ring errors with
  CQE results
- [Low] selftests/ofd_seals: in_child() duplicates wait_for() from
  ofd_seals_test.h
--

commit 50fce7066c5d751f3de6bcdf4723aae936d8fa45
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of sockets

This commit adds selftests for F_OFD_SEAL_ADDR and F_OFD_SEAL_SOCKOPT
covering standard socket calls, io_uring, and 32-bit compatibility
syscalls, along with shared loopback and helper utilities in sock_util.h.

> diff --git a/tools/testing/selftests/ofd_seals/addr.c b/tools/testing/sel=
ftests/ofd_seals/addr.c
> new file mode 100644
> index 0000000000000..efc537dc593b0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/addr.c

[ ... ]

> +TEST(unix_datagram)
> +{
> +	struct sockaddr_un sun =3D { .sun_family =3D AF_UNIX };
> +	int sv[2], fd;
> +	char c;
> +
> +	/* An abstract name, so nothing is left in a directory. */
> +	snprintf(sun.sun_path + 1, sizeof(sun.sun_path) - 1, "ofd-seals-%d",
> +		 getpid());
> +	fd =3D socket(AF_UNIX, SOCK_DGRAM, 0);
> +	ASSERT_LE(0, fd);
> +	ASSERT_EQ(0, bind(fd, (struct sockaddr *)&sun,
> +			  offsetof(struct sockaddr_un, sun_path) + 1 +
> +			  strlen(sun.sun_path + 1)));
> +	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_DGRAM, 0, sv));
> +	ASSERT_EQ(0, seal(sv[0], F_OFD_SEAL_ADDR));
> +	EXPECT_EQ(-1, sendto(sv[0], "n", 1, 0, (struct sockaddr *)&sun,
> +			     offsetof(struct sockaddr_un, sun_path) + 1 +
> +			     strlen(sun.sun_path + 1)));

[Severity: Low]
Does addr.c need to include <stddef.h> for offsetof()?  None of the headers
it includes pull in <stddef.h> directly, so this can fail to compile on
musl libc or under strict POSIX headers.

[ ... ]

> +TEST(io_uring)
> +{
> +	struct sockaddr_in sin, to;
> +	struct io_uring_sqe sqe;
> +	struct ring ring;
> +	int fd, rfd;
> +
> +	if (ring_init(&ring))
> +		SKIP(return, "no io_uring: %s", strerror(errno));

[ ... ]

> +	close(fd);
> +	close(rfd);
> +	close(ring.fd);
> +}

[Severity: Low]
Should this check the negative error returned by ring_init() and tear down
with ring_exit(&ring)?

ring_init() saves -errno before calling close(r->fd) on mmap failure and
returns that value, so formatting thread-local errno can report a stale or
clobbered error.  Calling close(ring.fd) also bypasses the shared
ring_exit() helper in ofd_seals_test.h.  The same applies to
io_uring_accept() here and TEST(io_uring) in sockopt.c.

[ ... ]

> +#ifdef __x86_64__
> +TEST(compat_entry)
> +{
> +	struct sockaddr_in *sin =3D low_page();
> +	int fd;
> +	long ret;
> +
> +	ASSERT_NE(NULL, sin);
> +	fd =3D socket(AF_INET, SOCK_STREAM, 0);
> +	ASSERT_LE(0, fd);
> +	loopback(sin, 0);
> +	if (int80_works() !=3D 1)
> +		SKIP(return, "no 32-bit system calls on this kernel");

[Severity: Low]
Can this mask an int80_works() failure as a skip?

int80_works() returns 0 when 32-bit emulation is unavailable and -1 when
fork()/waitpid() fails or int 0x80 returns an unexpected PID without
faulting.  Checking !=3D 1 skips on -1 instead of failing the test.  The sa=
me
check appears in TEST(compat_entry) in sockopt.c.

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/sock_util.h b/tools/testin=
g/selftests/ofd_seals/sock_util.h
> new file mode 100644
> index 0000000000000..3165f6d997a34
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sock_util.h

[ ... ]

> +static inline int in_child(int (*fn)(int), int fd)
> +{
> +	int status;
> +	pid_t pid =3D fork();
> +
> +	if (pid < 0)
> +		return -1;
> +	if (!pid)
> +		_exit(fn(fd));
> +	if (waitpid(pid, &status, 0) !=3D pid || !WIFEXITED(status))
> +		return -1;
> +	return WEXITSTATUS(status);
> +}

[Severity: Low]
Can in_child() reuse wait_for(pid) from ofd_seals_test.h instead of
duplicating the waitpid() and WIFEXITED()/WEXITSTATUS() logic?

> +
> +/* Run the request in @sqe and return its result: what the call would re=
turn. */
> +static inline int ring_run_sqe(struct ring *r, const struct io_uring_sqe=
 *sqe)
> +{
> +	int res, err;
> +
> +	*ring_sqe(r) =3D *sqe;
> +	err =3D ring_run(r, &res);
> +	return err ? err : res;
> +}

[Severity: Low]
Can ring_run_sqe() hide a ring_run() transport failure as an expected CQE
result?

ring_run() returns negative errors from io_uring_enter() separately from
the CQE result in *res, but ring_run_sqe() merges them.  In addr.c's
TEST(io_uring), where fd is sealed before any SQE runs and every check
expects -EPERM, an io_uring_enter() failure with -EPERM would silently pass
all four assertions without exercising F_OFD_SEAL_ADDR.

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/sockopt.c b/tools/testing/=
selftests/ofd_seals/sockopt.c
> new file mode 100644
> index 0000000000000..3141b9bf1955f
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sockopt.c

[ ... ]

> +#ifndef SO_DEVMEM_DONTNEED
> +#define SO_DEVMEM_DONTNEED	80
> +#endif

[Severity: Low]
Is hardcoding SO_DEVMEM_DONTNEED to 80 safe on parisc and sparc?

SO_DEVMEM_DONTNEED is architecture-specific (0x4050 on parisc, 0x0059 on
sparc).  When libc headers do not define it, passing 80 to setsockopt() in
TEST(setsockopt_refused) is rejected by do_sock_setsockopt() with EPERM,
causing EXPECT_NE(EPERM, errno) to fail.  Including <asm/socket.h> would
pick up the right value.

[ ... ]

> +TEST(owner_stays)
> +{
> +	int fd =3D socket(AF_INET, SOCK_DGRAM, 0), path;
> +	char link[64], old[64];
> +	struct stat st;
> +
> +	ASSERT_LE(0, fd);
> +	if (fchown(fd, 1, 1))
> +		SKIP(return, "may not give a socket away: %s", strerror(errno));
> +	snprintf(link, sizeof(link), "/proc/self/fd/%d", fd);
> +	path =3D open(link, O_PATH);
> +	ASSERT_LE(0, path);
> +	snprintf(old, sizeof(old), "/proc/self/fd/%d", path);
> +	ASSERT_EQ(0, chown(old, 2, 2));

[Severity: Low]
Can the fchown(fd, 1, 1) probe pass when the test lacks CAP_CHOWN or
mapped IDs?

If the test runs unprivileged as uid/gid 1, fchown(fd, 1, 1) is a no-op
that succeeds without CAP_CHOWN, so the later chown(old, 2, 2) fails with
EPERM instead of skipping.  In a user namespace where 1 is mapped but 2 or
3 is not, chown(old, 2, 2) or fchown(fd, -1, 3) similarly fails with
EINVAL instead of skipping.

[ ... ]

> +	EXPECT_EQ(1, sendmsg(sv[0], &msg, 0));
> +	memset(&u, 0, sizeof(u));
> +	msg.msg_controllen =3D sizeof(u.buf);
> +	iov.iov_base =3D &byte;
> +	EXPECT_EQ(1, recvmsg(sv[1], &msg, 0));
> +	EXPECT_EQ('c', byte);
> +	cmsg =3D CMSG_FIRSTHDR(&msg);
> +	ASSERT_NE(NULL, cmsg);
> +	EXPECT_EQ(SCM_RIGHTS, cmsg->cmsg_type);
> +	memcpy(&copy, CMSG_DATA(cmsg), sizeof(int));
> +	close(copy);

[Severity: Low]
Should these sendmsg(), recvmsg(), and SCM_RIGHTS checks use ASSERT_EQ
instead of EXPECT_EQ?

If sendmsg() fails, execution falls through into a blocking recvmsg() on
the same thread until the harness times out.  If recvmsg() fails, u.buf
remains zeroed with msg_controllen unchanged, so CMSG_FIRSTHDR() is
non-NULL and close(copy) closes fd 0.  The same send/recv hang pattern
appears in control_data() here and in udp_connected() and unix_datagram()
in addr.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D15
