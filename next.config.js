module.exports = {
  output: "standalone",
  images: {
    remotePatterns: [
      {
        protocol: "https",
        hostname: "storage.chuni.best",
        port: "",
        pathname: "/**",
        search: "",
      },
    ],
  },
};
